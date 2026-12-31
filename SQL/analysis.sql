-- average roe and cet1 percentages
SELECT fiscal_year, COUNT(DISTINCT bank) AS banks, 
ROUND(AVG(roe) * 100, 2) AS avg_roe_percentage, 
ROUND(AVG(cet1_ratio) * 100, 2) AS avg_cet1_percentage
FROM bank_finances
GROUP BY fiscal_year
ORDER BY fiscal_year;

-- annual roe ranking
SELECT fiscal_year, bank,
ROUND(roe * 100, 2) AS roe_percentage, 
RANK() OVER (
PARTITION BY fiscal_year
ORDER BY roe DESC) AS roe_rank
FROM bank_finances
ORDER BY fiscal_year, roe_rank;

-- net profit margin
SELECT fiscal_year, bank, total_revenue, net_income, 
ROUND((net_income * 100.0) / total_revenue, 2) AS profit_margin_percentage,
RANK() OVER (
PARTITION BY fiscal_year 
ORDER BY (net_income * 1.0 / total_revenue) DESC) AS margin_rank
FROM bank_finances
ORDER BY fiscal_year, margin_rank;

-- year over year revenue growth
SELECT c.bank, c.fiscal_year, 
ROUND((((c.total_revenue-p.total_revenue)*100.0)/p.total_revenue), 2) AS revenue_growth_perc,
ROUND((((c.net_income-p.net_income)*100.0)/p.net_income), 2) AS income_growth_perc,
ROUND((((c.total_assets-p.total_assets)*100.0)/p.total_assets), 2) AS asset_growth_perc,
ROUND((((c.total_deposits-p.total_deposits)*100.0)/p.total_deposits),2) AS deposit_growth_perc
FROM bank_finances c
INNER JOIN bank_finances p
ON c.bank = p.bank AND c.fiscal_year = p.fiscal_year + 1
ORDER BY c.bank, c.fiscal_year;

-- comparison benchmarks 
WITH comparison_avg AS (
SELECT fiscal_year, AVG(roe) AS avg_roe, AVG(cet1_ratio) AS avg_cet1
FROM bank_finances
GROUP BY fiscal_year)

SELECT a.bank, a.fiscal_year, 
ROUND(a.roe*100, 2) AS roe_perc,
ROUND(c.avg_roe*100, 2) AS avg_roe_perc,
ROUND((a.roe-c.avg_roe)*100, 2) AS roe_difference_pp,
ROUND(a.cet1_ratio*100, 2) AS cet1_perc,
ROUND(c.avg_cet1*100, 2) AS avg_cet1_perc,
ROUND((a.cet1_ratio-c.avg_cet1)*100, 2) AS cet1_difference_pp
FROM bank_finances a
INNER JOIN comparison_avg c
ON a.fiscal_year = c.fiscal_year
ORDER BY a.fiscal_year, a.roe DESC;

-- overall performance from FY2024 to FY2026
SELECT c.bank,
ROUND(100.0*(c.total_revenue-p.total_revenue)/p.total_revenue, 2) AS revenue_growth_perc, 
ROUND(100.0*(c.net_income-p.net_income)/p.net_income, 2) AS income_growth_perc, 
ROUND(100.0*(c.total_assets-p.total_assets)/p.total_assets, 2) AS assets_growth_perc,
ROUND(100.0*(c.total_deposits-p.total_deposits)/p.total_deposits, 2) AS deposits_growth_perc,
ROUND(100.0*(c.roe-p.roe), 2) AS roe_change_pp,
ROUND(100.0*(c.cet1_ratio-p.cet1_ratio), 2) AS cet1_change_pp
FROM bank_finances c
INNER JOIN bank_finances p
ON c.bank = p.bank AND c.fiscal_year = p.fiscal_year + 2
ORDER BY income_growth_perc DESC;

-- profitability and capital trade offs 
WITH performance AS ( --from previous query 
SELECT c.bank,
ROUND(100.0*(c.total_revenue-p.total_revenue)/p.total_revenue, 2) AS revenue_growth_perc, 
ROUND(100.0*(c.net_income-p.net_income)/p.net_income, 2) AS income_growth_perc, 
ROUND(100.0*(c.total_assets-p.total_assets)/p.total_assets, 2) AS assets_growth_perc,
ROUND(100.0*(c.total_deposits-p.total_deposits)/p.total_deposits, 2) AS deposits_growth_perc,
ROUND(100.0*(c.roe-p.roe), 2) AS roe_change_pp,
ROUND(100.0*(c.cet1_ratio-p.cet1_ratio), 2) AS cet1_change_pp
FROM bank_finances c
INNER JOIN bank_finances p
ON c.bank = p.bank AND c.fiscal_year = p.fiscal_year + 2
ORDER BY income_growth_perc DESC)

SELECT bank, roe_change_pp, cet1_change_pp, 
CASE 
WHEN roe_change_pp > 0 AND cet1_change_pp > 0 THEN 'Increased ROE and CET1'
WHEN roe_change_pp > 0 AND cet1_change_pp < 0 THEN 'Increased ROE, Decreased CET1'
WHEN roe_change_pp < 0 AND cet1_change_pp > 0 THEN 'Decreased ROE, Increased CET1'
WHEN roe_change_pp < 0 AND cet1_change_pp < 0 THEN 'Decreased ROE, Decreased CET1'
WHEN roe_change_pp > 0 AND cet1_change_pp = 0 THEN 'Increased ROE, No change to CET1'
WHEN roe_change_pp < 0 AND cet1_change_pp = 0 THEN 'Decreased ROE, No change to CET1'
WHEN roe_change_pp = 0 AND cet1_change_pp > 0 THEN 'No change to ROE, Increased CET1'
WHEN roe_change_pp = 0 AND cet1_change_pp < 0 THEN 'No change to ROE, Decreased CET1'
WHEN roe_change_pp = 0 AND cet1_change_pp = 0 THEN 'No change to either'
ELSE 'Missing Data'
END AS classified
FROM performance
ORDER BY roe_change_pp DESC;
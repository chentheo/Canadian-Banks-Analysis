# Canadian-Banks-Analysis
Financial analysis of the 6 largest banks in Canada from FY2024 to FY2026 using SQL and Excel to compare profitability, growth, and capital.

This project was used to further apply concepts learnt from an introductory financial markets course and gain some practical experience working with Excel, SQL, and financial statements. 

The analysis covers RBC, TD, CIBC, BMO, Scotiabank, and National Bank. 

# Dashboard 
The main dashboard allows users to select a bank and fiscal year to see results, trends, and comparisons against rival banks.

![Dashboard Preview](Dashboard.png)

# Findings

-- Profitability 
- Average ROE increased from 12.18% to 14.73%, with 5 out of 6 banks improving ROE.
- RBC having the highest ROE in 2026 at 17.4%

-- Earnings Growth
- TD had the largest net income growth at 93.53% between 2024 and 2026 (132.28% between 2024 and 2025)
- Earnings peaked during 2025, partially aided by a 8.6 billion net gain from the sale of its Charles Schwab shares
- Net income declined in 2026, showing how one time gains could distort year over year information

-- Asset Growth
- National Bank had the highest asset growth of 39.28%, partially aided by the acquisition of Canadian Western Bank in Feb 2025
- NB share of combined assets rose from 5.40% to 6.69%
- Even with highest asset growth, National Bank was the only bank where ROE declined over the period, dropping from 17.2% to 15.7%

-- Capital Strength
- RBC and TD were the only banks that increased both ROE and CET1 ratios during the 3 fiscal years.
- BMO, CIBC, Scotiabank were able to increase ROE despite having their CET1 ratios decline.

# Tools and Methods 
SQL (SQLite)
- 7 queries
- window functions for performance ranking
- self-join used for year over year calculations
- common table expression used for comparison benchmarks
- CASE statements used for classifying performance

Excel 
- interactive dashboard and charts
- pivottables for asset comparison
- power query for importing the SQL results

# Limitations
- analysis covers three fiscal years and uses the reported financial figures, which may have been influenced by one time transactions.
- Power Query refresh may only work on windows.

# Sources
- financial data was collected from published annual reports
- report links and page numbers are available on the dashboard excel document

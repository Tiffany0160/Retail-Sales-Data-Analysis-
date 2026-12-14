# Project Brief and Step-by-Step Build Guide

## Your role
Junior Data Analyst — fictional South African retail business.

## Objective
Turn raw sales data into a reliable dashboard and short management report.

## Step 1 — Understand the data
Open `retail_sales_raw.csv` in Excel or LibreOffice Calc.
- Confirm there are 1,200 records and 14 columns.
- Identify the meaning of each column.
- Keep this file unchanged; it is your raw source.
- Note the intentional issues: missing Region, missing ProductName, missing DiscountRate, Quantity = 0 and an invalid date.

## Step 2 — Clean the data in Power BI (Power Query)
1. Open Power BI Desktop → Get data → Text/CSV → select the raw CSV → Transform Data.
2. Set OrderDate to Date; Quantity to Whole Number; prices, revenue, profit and unit cost to Decimal Number; DiscountRate to Decimal Number.
3. Filter out the row with an invalid date, or correct it only if you can verify the intended date (you cannot verify it here, so remove it and document why).
4. Investigate Quantity = 0. Remove the invalid transaction and document the rule.
5. Replace blank Region with `Unknown`.
6. Replace blank ProductName with `Unknown Product`.
7. Replace blank DiscountRate with `0` only if you clearly document this assumption; otherwise leave null and exclude it from discount analysis.
8. Check for duplicate OrderID values. Do not remove anything unless a duplicate is actually present.
9. Close & Apply. Rename the query/table `RetailSales`.
10. Export the cleaned table as `retail_sales_clean.csv` if your Power BI version/workflow supports it. Alternatively, save a cleaned copy using Power Query or use the Power BI table for analysis.

**Cleaning log:** create a table with Issue, Rows affected, Action, Reason. Record actual counts after filtering.

## Step 3 — SQL analysis
1. Install DB Browser for SQLite (free).
2. Create a database called `retail_analysis.db`.
3. Import your cleaned CSV as a table named `retail_sales`.
4. Open `analysis_queries.sql` and run each query.
5. Save screenshots of query results for your portfolio.
6. Add any extra query you can explain confidently.

## Step 4 — Build the Power BI dashboard
Create a single-page report titled **Retail Sales Performance — 2025**.

Required KPI cards:
- Total Revenue (ZAR)
- Total Profit (ZAR)
- Total Orders
- Units Sold

Required visuals:
- Line chart: Revenue by month
- Bar chart: Revenue by Category
- Bar chart: Profit by Region
- Bar chart: Top 10 Products by Units Sold
- Donut or column chart: Revenue by Sales Channel
- Slicers: OrderDate, Region, Category, SalesChannel

Suggested DAX measures (adjust table/column names if needed):
```DAX
Total Revenue = SUM(RetailSales[Revenue_ZAR])
Total Profit = SUM(RetailSales[Profit_ZAR])
Total Orders = DISTINCTCOUNT(RetailSales[OrderID])
Units Sold = SUM(RetailSales[Quantity])
Profit Margin % = DIVIDE([Total Profit], [Total Revenue], 0)
Average Order Value = DIVIDE([Total Revenue], [Total Orders], 0)
```

## Step 5 — Analyse, do not just describe
Write 3–5 findings based on your actual dashboard. Examples of the *type* of finding (not pre-filled answers):
- The strongest revenue month was ___, with R___.
- The highest-revenue category was ___, contributing ___% of revenue.
- The region with the highest profit was ___.
- Online/in-store revenue differed by ___%.
- Higher discounts were associated with ___ profit pattern.

For each finding, state the evidence and why it matters.

## Step 6 — Recommendations
Write 2–3 practical recommendations linked to your findings. Example formats:
- Increase stock availability for [product/category] because [measured evidence].
- Review discount levels for [segment] because [measured evidence].
- Investigate [region/channel] because [measured evidence].
Avoid recommendations unsupported by the data.

## Step 7 — Final portfolio deliverables
Your GitHub project should contain:
- README.md (business problem, tools, process, key findings)
- retail_sales_raw.csv (synthetic data)
- retail_sales_clean.csv (your cleaned output)
- analysis_queries.sql
- Power BI `.pbix` file
- dashboard screenshot (`dashboard.png`)
- cleaning log (`cleaning_log.xlsx` or `.csv`)
- short report (`findings_and_recommendations.pdf`)

## Step 8 — Interview explanation
Use this structure:
"I worked on a self-directed retail sales analysis project using a synthetic South African dataset. I cleaned the data in Power Query, analysed sales and profitability using SQL, and built a Power BI dashboard. I investigated monthly trends, product and category performance, regional results and sales channels. I documented data-quality decisions and made recommendations based on the results."

## Completion checklist
- [ ] Raw file preserved
- [ ] Data types checked
- [ ] Invalid date handled and documented
- [ ] Zero-quantity row handled and documented
- [ ] Missing values handled and documented
- [ ] SQL queries run and screenshots saved
- [ ] Dashboard has 4 KPI cards, 5+ visuals and slicers
- [ ] 3–5 findings calculated from the data
- [ ] 2–3 evidence-based recommendations
- [ ] GitHub README and project files published

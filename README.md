# 📊 Retail Sales Data Analysis – 2025

## Project Overview

This project focuses on analysing retail sales data for a fictional South African retail business during 2025.

The purpose of this project is to investigate sales performance, identify trends, understand customer purchasing patterns and evaluate business profitability using data analysis tools.

The project demonstrates practical skills in data cleaning, data analysis, SQL querying, data visualisation and business reporting.

## 🎯 Business Objectives

The analysis aims to answer the following business questions:

- What is the total revenue and profit generated?
- How many orders were placed?
- Which months generated the highest revenue?
- Which product categories perform best?
- What are the top 10 best-selling products?
- Which regions generate the highest revenue and profit?
- Which sales channels perform best?
- How do discounts relate to profitability?

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Data cleaning and exploratory analysis |
| Power BI | Interactive dashboards and visualisation |
| SQL (SQLite) | Data querying and business analysis |
| DB Browser for SQLite | Database management and SQL execution |
| GitHub | Project documentation and portfolio management |

## 📁 Dataset Information

The project uses a fictional retail sales dataset.

**Dataset details:**
- Original records: 1,200
- Cleaned records: 1,198
- Number of columns: 14
- Reporting period: January–December 2025
- Currency: South African Rand (ZAR)

### Dataset Columns

1. OrderID
2. OrderDate
3. CustomerID
4. ProductID
5. ProductName
6. Category
7. Quantity
8. UnitPrice_ZAR
9. DiscountRate
10. UnitCost_ZAR
11. Revenue_ZAR
12. Profit_ZAR
13. Region
14. SalesChannel

## 🧹 Data Cleaning

Data cleaning was performed using Microsoft Excel.

The cleaning process included:

- Identifying missing values.
- Handling missing product names.
- Handling missing regional information.
- Identifying invalid dates.
- Removing invalid transactions.
- Checking for duplicate order IDs.
- Checking numerical data types.
- Reviewing quantities, revenue and profit.
- Validating the cleaned dataset.

The final cleaned dataset contains 1,198 records.

## 📈 Excel Analysis

Excel was used to prepare and explore the dataset.

The analysis included:
- Data cleaning.
- Data validation.
- Sales calculations.
- Revenue and profit analysis.
- Category and regional comparisons.
- Exploratory data analysis.

## 🗄️ SQL Analysis

SQL was used to query and investigate the cleaned retail sales dataset.

Database: `Retail_Sales_2025.db`

Main table: `Retail_Sales_Cleaned`

The SQL analysis includes:

1. Total revenue, profit and order count.
2. Monthly revenue analysis.
3. Revenue and profit by product category.
4. Top 10 best-selling products.
5. Regional sales performance.
6. Sales channel comparison.
7. Discount impact analysis.
8. Data quality checks.

Example SQL query:

```sql
SELECT
    COUNT(DISTINCT OrderID) AS Total_Orders,
    ROUND(SUM(Revenue_ZAR), 2) AS Total_Revenue_ZAR,
    ROUND(SUM(Profit_ZAR), 2) AS Total_Profit_ZAR
FROM Retail_Sales_Cleaned;
```

## 📊 Power BI Dashboard

An interactive Power BI dashboard was developed to visualise retail sales performance.

### Dashboard KPIs

- Total Revenue (ZAR)
- Total Profit (ZAR)
- Total Orders
- Units Sold

### Dashboard Visualisations

- Revenue by Month.
- Revenue by Category.
- Profit by Region.
- Top 10 Products by Units Sold.
- Revenue by Sales Channel.

### Interactive Filters

- Order Date
- Region
- Category
- Sales Channel

Power BI was used to make the sales information easier to understand and interpret.

## 📂 Project Structure

```text
Tiffany_Data_Analyst_Portfolio/
│
├── 01_Datasets/
│   └── Retail_Sales_Cleaned.csv
│
├── 02_Excel_Analysis/
│
├── 03_SQL_Analysis/
│   ├── Retail_Sales_2025.db
│   └── Retail_Sales_Analysis_Queries.sql
│
├── 04_PowerBI_Dashboard/
│   └── Retail_Sales_Analysis_2025.pbix
│
├── 05_Python_Analysis/
│
├── 06_Project_Report/
│
├── 07_Screenshots/
│
└── README.md
```

## 💡 Skills Demonstrated

Through this project, I developed and demonstrated practical skills in:

- Data cleaning and preparation.
- Exploratory Data Analysis (EDA).
- Microsoft Excel.
- SQL queries and database management.
- SQLite.
- Power BI dashboards.
- Data visualisation.
- Business intelligence.
- Data validation.
- Analytical thinking.
- Communicating business insights.

## 📌 Project Status

Project in progress.

Further analysis, documentation and portfolio improvements will be added as the project develops.

## 👩‍💻 Author

**Tiffany Elias**

Aspiring Data Analyst | Software Developer | IT Professional

Location: Johannesburg, South Africa

GitHub: https://github.com/Tiffany0160

LinkedIn: https://www.linkedin.com/in/TiffanyElias/

---

*This project was developed for educational and portfolio purposes using fictional retail sales data.*

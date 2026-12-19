# Retail Sales Analysis: SQL & Power BI

![Dashboard](powerbi/my_dashboard.png)

## Business Problem
An online retailer wants to understand its sales performance: when it earns the most, which products drive revenue, and which customers are worth keeping.
This project cleans and analyzes transaction records in SQL and presents the results in a Power BI dashboard.

## Questions
1. How does revenue change over time?
2. Which products sell the most?
3. Who are the most valuable customers? *(RFM customer segmentation in progress)*

## Key Findings
All figures are net revenue (sales minus cancellations).

**Overview:** £18.93M revenue, 39,516 orders, 5,852 customers, and an average order value of £479.02.

**Revenue over time**
- Revenue peaks in October and November. The top three months are November 2011 (£1.43M), November 2010 (£1.39M) and October 2010 (£1.07M).
- The lowest months are April 2011 (£482K), February 2011 (£500K) and February 2010 (£525K).
- January to November 2011 revenue (£8.57M) is 2.3% higher than January to November 2010 (£8.38M). December is excluded because December 2011 has only 9 days of data.
- The peaks come from order volume, not larger orders: the three peak months average about 2,570 orders, against about 1,480 in other months, while average order value stays close to the overall average.
- Two years of data suggest seasonality but are not enough to prove it.

**Products**
- The Regency Cakestand earns the most revenue (£314K) but sold only 25,028 units.
- The best seller by units is the World War 2 Gliders (104,435 units), which earned only £24K, about £0.23 per unit.
- Four products rank in the top 10 for both revenue and units: Jumbo Bag Red Retrospot, White Hanging Heart T-Light Holder, Small Popcorn Holder and Assorted Colour Bird Ornament.
- Revenue is spread widely: the top 10 products (about 0.2% of 4,747 products) generate 7.63% of revenue, and the best product only 1.66%.

## Dataset
Online Retail II (UCI Machine Learning Repository): transactions of a UK-based
online retailer from December 2009 to December 2011. The Kaggle copy of the
dataset was used.
- 1,067,371 rows, 8 columns
- 5,942 customers (5,875 after cleaning), 43 countries
- 5,305 stock codes (4,747 products after converting codes to uppercase)

## Tools
PostgreSQL (pgAdmin), Power BI

## Data Cleaning
The raw table (`sales_data`) was left untouched, and a cleaned copy (`sales_clean`)
was created in `sql/02_clean_data.sql`.

| Step | Rows |
|---|---|
| Raw data | 1,067,371 |
| Removed: price of 0 or below | 6,225 |
| Removed: non-product stock codes (postage, fees, adjustments, test entries) | 5,778 |
| Removed: exact duplicates | 34,035 |
| **Clean data** | **1,021,333** |

Decisions made:
- Cancelled invoices were kept, so revenue is net of cancellations.
- Rows with a missing customer ID (22.8% of raw rows) were kept, and are excluded only from
  the customer analysis.
- The 92 non-standard stock codes were reviewed one by one. The decisions and
  reasons are in `docs/non_products_decisions.csv`.
- Stock codes were converted to uppercase, so `85123A` and `85123a` count as one product.
- A `product_name` column was added: the most common description for each stock code,
  so a product with several spellings is not split into several rows.

## KPI Definitions
- **Revenue:** net revenue (sales minus cancellations)
- **Orders:** distinct invoices that are not cancellations
- **Customers:** distinct customers with at least one non-cancelled order (5,852).
  A further 23 customers appear only in cancellations and are not counted.
- **Average order value:** net revenue divided by orders

## Dashboard
`powerbi/Dashboard.pbix` contains:
- Five KPI cards: revenue, orders, customers, average order value and net units sold
- Monthly revenue trend (December 2011 is a partial month)
- Top 10 products by revenue
- A date slicer that filters every visual

## Project Status
Data profiling and cleaning, revenue trends, top products and the Power BI dashboard
are complete. Customer segmentation (RFM) is in progress.

## Structure of Project
```
Retail-Sales-SQL-PowerBI/
├── data/
│   └── online_retail_II.csv
├── docs/
│   └── non_products_decisions.csv
├── sql/
│   ├── 01_profile_data.sql
│   ├── 02_clean_data.sql
│   ├── 03_revenue_trends.sql
│   ├── 04_top_products.sql
│   └── 05_rfm_analysis.sql (in progress)
├── powerbi/
│   ├── Dashboard.pbix
│   └── my_dashboard.png
└── README.md
```

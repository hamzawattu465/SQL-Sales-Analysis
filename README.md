# SQL Sales Analysis

A guided portfolio project using MySQL to analyze sales, products,
customers and order cancellations. Query results were visualized
in Excel and documented in a report.

## Project Objective

Explore monthly sales, identify leading products and customers,
calculate average order value, and examine cancellations and
customers without orders.

## Dataset

AI-generated synthetic data for a fictional business in Pakistan:

- 80 customers
- 20 products
- 300 orders
- 750 order-item records
- Order dates: January–December 2025
- Currency: Pakistani rupees (PKR)

The database contains four related tables:
customers, products, orders and order_items.

## Tools and SQL Skills

- MySQL and MySQL Workbench
- Excel for charts
- JOIN and LEFT JOIN
- GROUP BY and aggregate functions
- COUNT DISTINCT
- CASE and NOT EXISTS
- DATE_FORMAT
- Sorting and filtering

## Main Results

| Metric | Result |
| --- | ---: |
| Total orders | 300 |
| Completed orders | 256 |
| Cancelled orders | 34 |
| Pending orders | 10 |
| Completed sales | PKR 2,864,480.00 |
| Average order value | PKR 11,189.38 |
| Cancellation rate | 11.33% |

## Key Findings

- December had the highest completed sales at PKR 321,682.50.
- August had the lowest completed sales at PKR 148,807.50.
- Power Bank generated the highest product revenue:
  PKR 495,300 from 99 units.
- Customer 025 spent the most:
  PKR 115,180 across 7 completed orders.
- Karachi generated the highest city revenue:
  PKR 858,347.50 across 69 completed orders.
- Seven customers had no orders of any status.
- Keychain had no completed sales.

## Calculation Rules

- Sales include Completed orders only.
- Sales = quantity × actual selling price from order_items.
- Average order value = completed sales / distinct completed orders.
- Cancellation rate = cancelled orders / all orders × 100.
- Distinct order IDs prevent double-counting after joining order items.

## Project Files

- [Dataset setup script](Sales_Practice_MySQL.sql)
- [Analysis queries](Sales_Analysis.sql)
- [Dataset guide](Dataset_Guide.txt)
- [Excel charts](Sales_Analysis_Charts.xlsx)
- [Analysis report](Sales_Analysis_Report.pdf)

## How to Run

1. Connect to a MySQL server using MySQL Workbench.
2. Run Sales_Practice_MySQL.sql once to create and populate
   the ali_sales_practice database.
3. Open Sales_Analysis.sql and run USE ali_sales_practice;
4. Execute the analysis queries individually.

The setup script creates a new database. If that database already
exists, use a fresh database name and update the USE statements
in both scripts before running. Do not rerun the setup into an
existing project database.

## Limitations

All records are synthetic and do not represent a real business
or real customer behaviour.

Costs, taxes, shipping and refunds are not modeled. Revenue is
not profit. The data does not establish why cancellations occurred
or why sales varied between months.

Excel charts use copied query results and require manual updates
if the underlying data changes.

## Author

Ali Hamza

[LinkedIn](https://www.linkedin.com/in/ali-hamza-8a34a1362)

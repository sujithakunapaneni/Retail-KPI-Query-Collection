# Retail KPI Query Collection — Project Report

## 1. Objective
Build a small local SQLite database and use SQL queries to produce readable retail key performance indicator (KPI) reports.

## 2. Database design
The database contains three related tables:
- **categories**: category identifier and category name.
- **products**: product identifier, product name, category, and integer rupee unit price.
- **sales**: sale identifier, product, quantity, ISO-formatted sale date, and region.

The product and sales tables use foreign keys to maintain valid relationships.

## 3. Sample data
The database contains three categories, eight products, and fifteen synthetic sales. One product has no sales, and one sale has a missing region stored as `NULL`.

## 4. Reports delivered
1. Overall sales KPIs: number of sales, units sold, total revenue, and average sale value.
2. Category performance: units sold and revenue by category.
3. Product performance: units sold and revenue, including unsold products.
4. Regional performance: number of sales and revenue by region, including missing region.
5. Top three sales: sale-level revenue sorted from highest to lowest, with sale ID as a tie-breaker.

A separate reconciliation check compares total revenue calculated from sales records against the sum of category revenue.

## 5. Observations
- The product report preserves unsold products through a `LEFT JOIN`.
- Missing regional information is displayed as `Missing region`.
- The top-three query has a stable order because it sorts by revenue descending and sale ID ascending.
- The reconciliation query is intended to confirm that the two revenue totals agree.

## 6. Execution
Run `python run_queries.py` from this folder. The script creates or refreshes `retail_kpi.db`, loads the sample records, and prints each report.

## 7. Limitations
All records are fictional. The model assumes one fixed price per product and does not include discounts, tax, returns, or inventory.

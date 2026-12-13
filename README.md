# Retail KPI Query Collection

A beginner-friendly SQLite and Python practical assignment that demonstrates retail sales analysis using synthetic data.

## Project contents

- `schema.sql` — creates the categories, products, and sales tables and inserts sample data.
- `queries.sql` — contains five analytical reports and one revenue reconciliation check.
- `run_queries.py` — creates/refreshes the SQLite database and runs all SQL reports.
- `report.md` — short project report with observations and limitations.
- `retail_kpi.db` — generated SQLite database (created after running the Python script).

## Requirements

- Python 3.8 or later
- No third-party Python packages are required. SQLite support is included with Python.

## How to run

1. Download or clone this repository.
2. Open a terminal in the project folder.
3. Run:

   ```bash
   python run_queries.py
   ```

4. The script creates `retail_kpi.db`, loads the sample data, and prints the reports.

If your system uses `python3`, run `python3 run_queries.py`.

## Data and assignment checks

- 3 categories: Electronics, Clothing, Home & Kitchen.
- 8 products and 15 synthetic sales records.
- Prices are integer rupee amounts (₹).
- Every sale date uses ISO text format (`YYYY-MM-DD`).
- Product 302 (Desk Lamp) is intentionally unsold.
- Sale 11 intentionally has a missing region (`NULL`).
- The reports cover overall KPIs, category revenue, product performance, regional revenue, and the top three sale records.
- A reconciliation query compares revenue calculated from sales with revenue summed across categories.

## Key SQL decisions

- `LEFT JOIN` is used in the product report so unsold products remain visible.
- `COALESCE` labels a missing region as `Missing region`.
- The top-three report uses `ORDER BY revenue DESC, sale_id ASC` to provide a deterministic tie-break.
- Revenue is calculated as `quantity * unit_price`.

## Limitations

This is fictional practice data, not real business data. It uses one fixed unit price per product and does not model discounts, tax, returns, inventory changes, or multiple currencies.

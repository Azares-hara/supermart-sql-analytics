# Supermart Grocery Sales - SQL Analytics

End-to-end SQL analysis of 9,994 grocery orders (Tamil Nadu, 2015-2018) to answer
four business questions from the management brief: overall performance, product
performance, discount vs profit, and geographic performance.

## Stack
SQLite + Python (pandas) for loading. Queries are plain ANSI-style SQL
(CTEs, window-free aggregations) - portable to PostgreSQL/MySQL.

## Quick start
```bash
python load_data.py          # rebuilds supermart.db from the CSV
sqlite3 supermart.db < queries.sql
```
Or open `supermart.db` in DB Browser for SQLite and run queries one by one.

## Schema
`orders(order_id, customer_name, category, sub_category, city, order_date,
region, sales, discount, profit, state, profit_margin)`

## Data cleaning done
- Mixed date formats in the source (`DD-MM-YYYY` and `M/D/YYYY`) parsed
  conditionally (`load_data.py`).
- Added `profit_margin` derived column.

## Key findings
- **Scale:** ~14.96M sales, 3.75M profit, 25.05% overall margin, 9,994 orders.
- **Categories are evenly split** (~13.6-15.2% share each); "Eggs, Meat & Fish"
  leads on both sales (2.27M) and profit (567K).
- **West is the top region** (4.80M sales, 32% of orders). **Data-quality flag:**
  "North" has exactly 1 order - likely a mislabeled region, not a real market.
- **Soft Drinks, Cookies, Chocolates, Masalas, Cakes**: high sales but margin
  below the 25% average -> candidates for pricing/discount review.
- **Discount does NOT erode margin here**: margin stays ~25% in every discount
  band. Profit is a near-fixed % of sales in this dataset, so discounting is
  not the margin lever management may assume - worth validating cost data.
- **Kanyakumari is the top city** (707K sales) but with a below-average margin
  (24.4%) - high volume, weak profitability.

## Files
| File | Purpose |
|---|---|
| `data/supermart_grocery_sales.csv` | Source data |
| `load_data.py` | Reproducible CSV -> SQLite loader with date cleaning |
| `schema.sql` | Table definition |
| `queries.sql` | All 9 business queries, grouped by objective |
| `supermart.db` | Prebuilt SQLite database |

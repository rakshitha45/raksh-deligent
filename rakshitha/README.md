# E-commerce SQLite Data Pipeline

## Summary
This project generates a synthetic e-commerce dataset, ingests the CSV files into a SQLite database, and provides ready-to-run analytical SQL queries. The `/data` directory contains interlinked tables for customers, products, orders, order items, and payments. `ingest.py` leverages pandas and sqlite3 to recreate the database tables whenever the CSVs change, ensuring a repeatable pipeline. `queries.sql` delivers both a comprehensive join view (`order_summary`) and targeted analytics for business insights.

## Project Structure
```
.
├── data/
│   ├── customers.csv
│   ├── order_items.csv
│   ├── orders.csv
│   ├── payments.csv
│   └── products.csv
├── ingest.py
├── queries.sql
├── ecommerce.db (generated after running ingest.py)
├── analysis.ipynb (optional; for exploratory data analysis)
└── erd.png (optional; entity relationship diagram)
```

- `analysis.ipynb` (optional): Placeholder for a Jupyter notebook where you can run exploratory data analysis, validate the dataset, or prototype new metrics.
- `erd.png` (optional): Placeholder for a visual ERD to document table relationships and serve as a reference during development.

## How to Run
1. `python ingest.py` – loads all CSV files into `ecommerce.db`, replacing existing tables.
2. Open `ecommerce.db` using your preferred SQLite client (GUI or CLI) to inspect tables.
3. Execute the statements in `queries.sql` to explore detailed order joins, the `order_summary` view, and the included analytics queries.

# dbt E-Commerce Analytics Pipeline

An end-to-end data transformation pipeline built with dbt Core and DuckDB,
demonstrating modern data engineering practices including layered data modeling,
data quality testing, and automated documentation with lineage tracking.

## Overview

This project builds a full analytics pipeline for e-commerce sales data using
dbt's layered architecture pattern. Raw CSV data is loaded as seeds, cleaned
and standardized in staging models, and transformed into analytics-ready mart
models that power business reporting.

## Tech Stack

- dbt Core
- DuckDB
- SQL
- Git

## Pipeline Architecture

### Seeds (Raw Layer)
- `raw_orders` — 10 e-commerce transactions with order status and amount
- `raw_customers` — 7 customer records with contact and location data

### Staging Layer
- `stg_orders` — Cleaned orders with typed columns, extracted month and year
- `stg_customers` — Standardized customers with combined full name and lowercase email

### Mart Layer
- `mart_customer_orders` — Customer-level summary with total orders, revenue,
average order value, and return counts
- `mart_monthly_revenue` — Monthly revenue breakdown by completed, returned,
and cancelled orders

## Key Concepts Covered

- Layered dbt modeling (seeds, staging, marts)
- SQL transformations and data standardization
- Data quality testing (unique, not_null, accepted_values)
- Ref functions for model dependencies
- Auto-generated documentation and data lineage
- DuckDB local data warehouse

## Data Quality Tests

Tests implemented across staging models:

| Model | Column | Tests |
|-------|--------|-------|
| stg_orders | order_id | unique, not_null |
| stg_orders | customer_id | not_null |
| stg_orders | status | not_null, accepted_values |
| stg_orders | amount | not_null |
| stg_customers | customer_id | unique, not_null |
| stg_customers | email | unique, not_null |

## How to Run

1. Clone the repo
2. Install dependencies:
```
   pip install dbt-core dbt-duckdb
```
3. Navigate into the project:
```
   cd dbt_pipeline
```
4. Load raw data:
```
   dbt seed
```
5. Run all models:
```
   dbt run
```
6. Run data quality tests:
```
   dbt test
```
7. Generate and view documentation:
```
   dbt docs generate
   dbt docs serve
```

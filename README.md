# dbt + LookML: Fintech Data Infrastructure

## Overview
A dbt project that transforms raw customer and transaction data into analytics-ready tables, plus a LookML view file for dashboarding.

## Data
- 1,000 customers
- 20,000 transactions
- 90 days of activity

## What I built

| Model | Purpose |
| :--- | :--- |
| `stg_customers.sql` | Clean customer data, normalize segments |
| `stg_transactions.sql` | Clean transaction data, extract date parts |
| `dim_customers.sql` | Join customers + transactions, create value tiers |
| `fct_transactions_daily.sql` | Daily aggregates by currency and type |

## Tests
- Unique: customer_id, transaction_id
- Not null: country, amount
- Accepted values: country in [UK, Poland, Spain, Portugal, UAE]

## LookML
Created `dim_customers.view.lkml` with:
- Dimensions: customer_id, country, segment, value tier
- Measures: customer_count, total_revenue
- Currency formatting (£)

## How to run

```bash
pip install dbt-duckdb
dbt seed
dbt run
dbt test

File Structure:
├── dbt_project.yml
├── README.md
├── dim_customers.view.lkml
├── models/
│   ├── staging/
│   │   ├── sources.yml
│   │   ├── stg_customers.sql
│   │   └── stg_transactions.sql
│   └── marts/
│       ├── dim_customers.sql
│       └── fct_transactions_daily.sql
└── seeds/
    ├── raw_customers.csv
    └── raw_transactions.csv

## Author
**Ansh Chordiya** 

[LinkedIn](https://www.linkedin.com/in/anshchordiya) 
[GitHub](https://github.com/anshchordiya)

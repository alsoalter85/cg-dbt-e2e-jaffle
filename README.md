# cg-dbt-e2e-jaffle

Throwaway dbt project for Scalestack Context Gateway end-to-end testing of the dbt Labs connector (PR 2806). Safe to delete after 2026-12-03.

Based on [dbt-labs/jaffle-shop](https://github.com/dbt-labs/jaffle-shop) (dbt Core 1.6+ (not Fusion 2.x; postgres is unsupported on Fusion)). Raw e-commerce data is **already loaded** into the warehouse schema `raw` (not via `dbt seed` for the large tables). Do not commit warehouse credentials.

## Warehouse sources (`raw` schema)

| Table | Rows |
| --- | ---: |
| raw_customers | 935 |
| raw_orders | 61,948 |
| raw_items | 90,900 |
| raw_products | 10 |
| raw_stores | 6 |
| raw_supplies | 65 |
| raw_payments | 113 (classic jaffle_shop; integer IDs, does not join the newer UUID orders) |

`seeds/payment_methods.csv` is a small dbt seed so `get_seed_details` has a real seed.

## What this project covers

Staging and mart models, sources, macros (`cents_to_dollars`, `generate_schema_name`), tests, a snapshot (`customers_snapshot`), an exposure (`jaffle_shop_executive_dashboard`), semantic models and metrics (including derived `average_order_value`), and a saved query (`customer_order_metrics`).

After connecting this repo in dbt, run `dbt deps` then `dbt build` (or a job with those commands) on a production environment with Semantic Layer enabled. Use a dbt Core environment on the compatible or latest-core track, not latest-fusion.

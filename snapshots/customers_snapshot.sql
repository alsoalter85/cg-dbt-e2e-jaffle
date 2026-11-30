{% snapshot customers_snapshot %}

{{
    config(
        unique_key="customer_id",
        strategy="check",
        check_cols=["customer_name"],
        hard_deletes="invalidate",
    )
}}

select
    customer_id,
    customer_name
from {{ ref('stg_customers') }}

{% endsnapshot %}

with source as (

    select * from {{ source('ecom', 'raw_payments') }}

),

renamed as (

    select
        id as payment_id,
        order_id as payment_order_id,
        payment_method,
        {{ cents_to_dollars('amount') }} as amount_usd

    from source

)

select * from renamed

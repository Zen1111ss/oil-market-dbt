{{ config(materialized='table') }}

with base as (

select
    commodity,
    price_date,
    price,

    lag(price) over(
        partition by commodity
        order by price_date
    ) as previous_price

from {{ ref('int_oil_price_daily') }}

)

select
    *,

    (price - previous_price)
        / previous_price * 100
        as pct_change,

    case
        when abs(
            (price - previous_price)
            / previous_price * 100
        ) > 5
        then true
        else false
    end as is_anomaly

from base
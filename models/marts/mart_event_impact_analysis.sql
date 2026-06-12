{{ config(materialized='table') }}

with event_prices as (

    select
        article_id,
        title,
        search_keyword,
        pub_date,
        event_date,
        commodity,
        days_from_event,
        oil_price
    from {{ ref('int_event_price_alignment') }}

),

pivoted as (

    select
        article_id,
        title,
        search_keyword,
        pub_date,
        event_date,
        commodity,

        max(case when days_from_event = -7 then oil_price end) as price_7_days_before,
        max(case when days_from_event = -3 then oil_price end) as price_3_days_before,
        max(case when days_from_event = -1 then oil_price end) as price_1_day_before,
        max(case when days_from_event = 0 then oil_price end) as price_on_event_day,
        max(case when days_from_event = 1 then oil_price end) as price_1_day_after,
        max(case when days_from_event = 3 then oil_price end) as price_3_days_after,
        max(case when days_from_event = 7 then oil_price end) as price_7_days_after

    from event_prices
    group by
        article_id,
        title,
        search_keyword,
        pub_date,
        event_date,
        commodity

)

select
    *,

    price_1_day_after - price_on_event_day as price_change_1_day,
    price_3_days_after - price_on_event_day as price_change_3_days,
    price_7_days_after - price_on_event_day as price_change_7_days,

    safe_divide(price_1_day_after - price_on_event_day, price_on_event_day) * 100 as pct_change_1_day,
    safe_divide(price_3_days_after - price_on_event_day, price_on_event_day) * 100 as pct_change_3_days,
    safe_divide(price_7_days_after - price_on_event_day, price_on_event_day) * 100 as pct_change_7_days

from pivoted
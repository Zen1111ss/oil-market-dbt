{{ config(materialized='table') }}

select
    e.article_id,
    e.title,
    e.search_keyword,
    e.pub_date,
    date(e.pub_date) as event_date,

    o.price_date,
    o.price,

    date_diff(
        o.price_date,
        date(e.pub_date),
        day
    ) as days_from_event

from {{ ref('stg_newsdata_oil_events') }} e

join {{ ref('int_oil_price_daily') }} o
    on o.price_date between
        date_sub(date(e.pub_date), interval 7 day)
        and
        date_add(date(e.pub_date), interval 7 day)
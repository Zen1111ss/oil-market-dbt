{{ config(materialized='table') }}

select
    e.article_id,
    e.search_keyword,
    e.title,
    e.source_name,
    e.pub_date,
    date(e.pub_date) as event_date,

    o.commodity,
    o.price_date,
    o.price as oil_price,
    o.source_system,

    date_diff(o.price_date, date(e.pub_date), day) as days_from_event

from {{ ref('stg_newsdata_oil_events') }} e
left join {{ ref('int_oil_price_daily') }} o
    on o.price_date between date_sub(date(e.pub_date), interval 3 day)
                        and date_add(date(e.pub_date), interval 3 day)
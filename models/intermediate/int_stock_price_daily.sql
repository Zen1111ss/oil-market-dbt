{{ config(materialized='view') }}

select
    symbol,
    date(trade_timestamp) as trade_date,
    avg(trade_price) as avg_trade_price,
    max(trade_price) as max_trade_price,
    min(trade_price) as min_trade_price,
    sum(trade_volume) as total_trade_volume
from {{ ref('stg_stock_prices') }}
group by symbol, trade_date
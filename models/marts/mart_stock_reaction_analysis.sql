{{ config(materialized='table') }}

select
    s.symbol,
    s.trade_date,
    s.avg_trade_price,
    s.max_trade_price,
    s.min_trade_price,
    s.total_trade_volume,

    avg(s.avg_trade_price) over (
        partition by s.symbol
        order by s.trade_date
        rows between 3 preceding and 1 preceding
    ) as avg_price_previous_3_days,

    s.avg_trade_price
      - avg(s.avg_trade_price) over (
            partition by s.symbol
            order by s.trade_date
            rows between 3 preceding and 1 preceding
        ) as price_anomaly,

    case
        when abs(
            s.avg_trade_price
            - avg(s.avg_trade_price) over (
                partition by s.symbol
                order by s.trade_date
                rows between 3 preceding and 1 preceding
              )
        ) > 2
        then true
        else false
    end as is_price_anomaly

from {{ ref('int_stock_price_daily') }} s
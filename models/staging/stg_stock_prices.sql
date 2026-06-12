SELECT
    symbol,
    CAST(trade_price AS FLOAT64) AS trade_price,
    CAST(trade_volume AS INT64) AS trade_volume,
    CAST(trade_timestamp AS TIMESTAMP) AS trade_timestamp,
    source,
    raw_json,
    CAST(ingestion_timestamp AS TIMESTAMP) AS ingestion_timestamp
FROM `data-management-2-497810.oil_market_project.raw_stock_prices`
WHERE trade_price IS NOT NULL


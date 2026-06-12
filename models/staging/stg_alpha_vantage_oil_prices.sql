SELECT
    commodity,
    interval_type,
    CAST(price_date AS DATE) AS price_date,
    CAST(price AS FLOAT64) AS price,
    source,
    raw_json,
    CAST(ingestion_timestamp AS TIMESTAMP) AS ingestion_timestamp
FROM `data-management-2-497810.oil_market_project.raw_alpha_vantage_oil_prices`
WHERE price IS NOT NULL
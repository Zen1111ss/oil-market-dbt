SELECT
    series_id,
    indicator_name,
    CAST(observation_date AS DATE) AS observation_date,
    CAST(value AS FLOAT64) AS value,
    source,
    raw_json,
    CAST(ingestion_timestamp AS TIMESTAMP) AS ingestion_timestamp
FROM `data-management-2-497810.oil_market_project.raw_fred_indicators`
WHERE value IS NOT NULL
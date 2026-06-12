SELECT
    title,
    article_id,
    source_name,
    CAST(pub_date AS TIMESTAMP) AS pub_date,
    search_keyword,
    raw_json,
    CAST(ingestion_timestamp AS TIMESTAMP) AS ingestion_timestamp
FROM `data-management-2-497810.oil_market_project.raw_newsdata_oil_events`
WHERE title IS NOT NULL
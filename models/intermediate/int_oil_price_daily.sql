{{ config(materialized='view') }}

select
    price_date as price_date,
    commodity,
    price,
    'alpha_vantage' as source_system
from {{ ref('stg_alpha_vantage_oil_prices') }}

union all

select
    observation_date as price_date,
    series_id as commodity,
    value as price,
    'fred' as source_system
from {{ ref('stg_fred_indicators') }}
where series_id in ('DCOILWTICO', 'DCOILBRENTEU')
{{ config(materialized='table') }}

SELECT
    city,
    avg_temperature,
    avg_windspeed,
    CASE
        WHEN avg_temperature > 30 THEN 'Hot City'
        WHEN avg_temperature >= 20 THEN 'Warm City'
        ELSE 'Cool City'
    END AS city_heat_label
FROM {{ ref('weather_by_city') }}
ORDER BY avg_temperature DESC
SELECT
    city,
    AVG(temperature) AS avg_temperature,
    AVG(windspeed) AS avg_windspeed
FROM {{ ref('weather_transformed') }}
GROUP BY city
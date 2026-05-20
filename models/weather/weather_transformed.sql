SELECT
    city,
    temperature,
    windspeed,
    winddirection,
    weathercode,
    CASE
        WHEN temperature > 30 THEN 'Hot'
        WHEN temperature >= 20 THEN 'Warm'
        ELSE 'Cool'
    END AS heat_category
FROM WEATHER_DB.RAW.weather
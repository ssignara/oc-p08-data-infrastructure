SELECT *
FROM {{ ref('fact_weather_measurements') }}
WHERE wind_speed_kmh < 0
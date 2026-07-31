SELECT *
FROM {{ ref('fact_weather_measurements') }}
WHERE temperature_c < -40 
   OR temperature_c > 55
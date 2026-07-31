select distinct
    weather_timestamp::date as date_id,
    extract(year from weather_timestamp) as year,
    extract(month from weather_timestamp) as month,
    extract(day from weather_timestamp) as day,
    extract(dow from weather_timestamp) as day_of_week
from {{ ref('int_weather_measurements') }}
where weather_timestamp is not null
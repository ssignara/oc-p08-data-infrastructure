select
    station_id,
    weather_timestamp::date as date_id,
    weather_timestamp,

    temperature_c,
    dew_point_c,
    humidity_pct,

    wind_direction,
    wind_speed_kmh,
    gust_kmh,

    pressure_hpa,
    rain_1h_mm,
    rain_3h_mm,

    uv_index,
    solar_radiation_w_m2,
    source_system

from {{ ref('int_weather_measurements') }}
where weather_timestamp is not null
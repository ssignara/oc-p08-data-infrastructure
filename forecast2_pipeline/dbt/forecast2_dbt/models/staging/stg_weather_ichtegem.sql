with source_data as (

    select
        _airbyte_raw_id,
        _airbyte_extracted_at,
        _airbyte_generation_id,

        "Date" as raw_date,
        "Time" as raw_time,
        "Temperature" as raw_temperature_f,
        "Dew_Point" as raw_dew_point_f,
        "Humidity" as raw_humidity,
        "Wind" as raw_wind_direction,
        "Speed" as raw_wind_speed_mph,
        "Gust" as raw_gust_mph,
        "Pressure" as raw_pressure_in,
        "Precip__Rate_" as raw_rain_rate_in,
        "Precip__Accum_" as raw_daily_rain_in,
        "UV" as raw_uv,
        "Solar" as raw_solar_radiation

    from public."Ichtegem"

),

filtered as (

    select *
    from source_data
    where raw_date is not null
      and raw_time is not null

)

select
    _airbyte_raw_id,
    _airbyte_extracted_at,
    _airbyte_generation_id,

    raw_date,
    raw_time,

    to_timestamp(lpad(raw_date::text, 6, '0') || ' ' || raw_time, 'MMDDYY HH12:MI AM') as weather_timestamp,

    nullif(regexp_replace(raw_temperature_f, '[^0-9\.\-]', '', 'g'), '')::numeric as temperature_f,
    nullif(regexp_replace(raw_dew_point_f, '[^0-9\.\-]', '', 'g'), '')::numeric as dew_point_f,
    nullif(regexp_replace(raw_humidity, '[^0-9\.\-]', '', 'g'), '')::numeric as humidity_pct,

    nullif(raw_wind_direction, '') as wind_direction,

    nullif(regexp_replace(raw_wind_speed_mph, '[^0-9\.\-]', '', 'g'), '')::numeric as wind_speed_mph,
    nullif(regexp_replace(raw_gust_mph, '[^0-9\.\-]', '', 'g'), '')::numeric as gust_mph,
    nullif(regexp_replace(raw_pressure_in, '[^0-9\.\-]', '', 'g'), '')::numeric as pressure_in,
    nullif(regexp_replace(raw_rain_rate_in, '[^0-9\.\-]', '', 'g'), '')::numeric as rain_rate_in,
    nullif(regexp_replace(raw_daily_rain_in, '[^0-9\.\-]', '', 'g'), '')::numeric as daily_rain_in,
    raw_uv::numeric as uv_index,
    nullif(regexp_replace(raw_solar_radiation, '[^0-9\.\-]', '', 'g'), '')::numeric as solar_radiation_w_m2

from filtered
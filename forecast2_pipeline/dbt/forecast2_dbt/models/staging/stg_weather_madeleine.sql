with source_data as (

    select
        _airbyte_raw_id,
        _airbyte_extracted_at,
        _airbyte_generation_id,
        "Date_Time_Temperature_Dew_Point_Humidity_Wind_Speed_Gu_35537565" as raw_line
    from public."Madeleine"

),

filtered as (

    select *
    from source_data
    where raw_line is not null
      and raw_line <> ';;;;;;;;;;;;'
      and raw_line <> ''

),

parsed as (

    select
        _airbyte_raw_id,
        _airbyte_extracted_at,
        _airbyte_generation_id,
        raw_line,

        split_part(raw_line, ';', 1) as raw_date,
        split_part(raw_line, ';', 2) as raw_time,
        split_part(raw_line, ';', 3) as raw_temperature_f,
        split_part(raw_line, ';', 4) as raw_dew_point_f,
        split_part(raw_line, ';', 5) as raw_humidity,
        split_part(raw_line, ';', 6) as raw_wind_direction,
        split_part(raw_line, ';', 7) as raw_wind_speed_mph,
        split_part(raw_line, ';', 8) as raw_gust_mph,
        split_part(raw_line, ';', 9) as raw_pressure_in,
        split_part(raw_line, ';', 10) as raw_rain_rate_in,
        split_part(raw_line, ';', 11) as raw_daily_rain_in,
        split_part(raw_line, ';', 12) as raw_uv,
        split_part(raw_line, ';', 13) as raw_solar_radiation

    from filtered

)

select
    _airbyte_raw_id,
    _airbyte_extracted_at,
    _airbyte_generation_id,
    raw_line,

    raw_date,
    raw_time,

    to_timestamp(raw_date || ' ' || raw_time, 'MMDDYY HH12:MI AM') as weather_timestamp,

    nullif(regexp_replace(raw_temperature_f, '[^0-9\.\-]', '', 'g'), '')::numeric as temperature_f,
    nullif(regexp_replace(raw_dew_point_f, '[^0-9\.\-]', '', 'g'), '')::numeric as dew_point_f,
    nullif(regexp_replace(raw_humidity, '[^0-9\.\-]', '', 'g'), '')::numeric as humidity_pct,

    nullif(raw_wind_direction, '') as wind_direction,

    nullif(regexp_replace(raw_wind_speed_mph, '[^0-9\.\-]', '', 'g'), '')::numeric as wind_speed_mph,
    nullif(regexp_replace(raw_gust_mph, '[^0-9\.\-]', '', 'g'), '')::numeric as gust_mph,
    nullif(regexp_replace(raw_pressure_in, '[^0-9\.\-]', '', 'g'), '')::numeric as pressure_in,
    nullif(regexp_replace(raw_rain_rate_in, '[^0-9\.\-]', '', 'g'), '')::numeric as rain_rate_in,
    nullif(regexp_replace(raw_daily_rain_in, '[^0-9\.\-]', '', 'g'), '')::numeric as daily_rain_in,
    nullif(regexp_replace(raw_uv, '[^0-9\.\-]', '', 'g'), '')::numeric as uv_index,
    nullif(regexp_replace(raw_solar_radiation, '[^0-9\.\-]', '', 'g'), '')::numeric as solar_radiation_w_m2

from parsed
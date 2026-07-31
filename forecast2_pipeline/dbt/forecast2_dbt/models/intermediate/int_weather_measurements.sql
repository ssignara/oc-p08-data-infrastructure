with weather_underground_madeleine as (

    select
        'ILAMAD25' as station_id,
        weather_timestamp,

        round(((temperature_f - 32) * 5.0 / 9.0)::numeric, 2) as temperature_c,
        round(((dew_point_f - 32) * 5.0 / 9.0)::numeric, 2) as dew_point_c,
        humidity_pct,

        wind_direction,
        round((wind_speed_mph * 1.60934)::numeric, 2) as wind_speed_kmh,
        round((gust_mph * 1.60934)::numeric, 2) as gust_kmh,
        round((pressure_in * 33.8639)::numeric, 2) as pressure_hpa,
        round((rain_rate_in * 25.4)::numeric, 2) as rain_1h_mm,
        round((daily_rain_in * 25.4)::numeric, 2) as rain_3h_mm,

        uv_index,
        solar_radiation_w_m2,
        'Weather Underground' as source_system

    from {{ ref('stg_weather_madeleine') }}
    where weather_timestamp is not null

),

weather_underground_ichtegem as (

    select
        'IICHTE19' as station_id,
        weather_timestamp,

        round(((temperature_f - 32) * 5.0 / 9.0)::numeric, 2) as temperature_c,
        round(((dew_point_f - 32) * 5.0 / 9.0)::numeric, 2) as dew_point_c,
        humidity_pct,

        wind_direction,
        round((wind_speed_mph * 1.60934)::numeric, 2) as wind_speed_kmh,
        round((gust_mph * 1.60934)::numeric, 2) as gust_kmh,
        round((pressure_in * 33.8639)::numeric, 2) as pressure_hpa,
        round((rain_rate_in * 25.4)::numeric, 2) as rain_1h_mm,
        round((daily_rain_in * 25.4)::numeric, 2) as rain_3h_mm,

        uv_index,
        solar_radiation_w_m2,
        'Weather Underground' as source_system

    from {{ ref('stg_weather_ichtegem') }}
    where weather_timestamp is not null

),

infoclimat as (

    select
        station_id,
        weather_timestamp,

        temperature_c,
        dew_point_c,
        humidity_pct,

        wind_direction_deg::text as wind_direction,
        wind_speed_kmh,
        gust_kmh,
        pressure_hpa,
        rain_1h_mm,
        rain_3h_mm,

        null::numeric as uv_index,
        null::numeric as solar_radiation_w_m2,
        'InfoClimat' as source_system

    from {{ ref('stg_infoclimat_hourly') }}
    where weather_timestamp is not null

)

select * from weather_underground_madeleine
union all
select * from weather_underground_ichtegem
union all
select * from infoclimat
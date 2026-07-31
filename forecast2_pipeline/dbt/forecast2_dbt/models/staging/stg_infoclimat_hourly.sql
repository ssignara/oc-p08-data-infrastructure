with station_hourly as (

    select
        key as station_id,
        value as hourly_array
    from public."infoClimat_stations",
         jsonb_each(hourly)

),

exploded as (

    select
        station_id,
        jsonb_array_elements(hourly_array) as hourly_record
    from station_hourly

)

select
    station_id,
    (hourly_record ->> 'dh_utc')::timestamp as weather_timestamp,

    nullif(hourly_record ->> 'temperature', '')::numeric as temperature_c,
    nullif(hourly_record ->> 'point_de_rosee', '')::numeric as dew_point_c,
    nullif(hourly_record ->> 'humidite', '')::numeric as humidity_pct,
    nullif(hourly_record ->> 'pression', '')::numeric as pressure_hpa,

    nullif(hourly_record ->> 'vent_moyen', '')::numeric as wind_speed_kmh,
    nullif(hourly_record ->> 'vent_rafales', '')::numeric as gust_kmh,
    nullif(hourly_record ->> 'vent_direction', '')::numeric as wind_direction_deg,

    nullif(hourly_record ->> 'pluie_1h', '')::numeric as rain_1h_mm,
    nullif(hourly_record ->> 'pluie_3h', '')::numeric as rain_3h_mm,

    hourly_record ->> 'id_station' as id_station_raw

from exploded
where hourly_record is not null
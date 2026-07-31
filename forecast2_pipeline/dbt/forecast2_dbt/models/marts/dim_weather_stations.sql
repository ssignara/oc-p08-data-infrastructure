select
    'ILAMAD25' as station_id,
    'La Madeleine' as station_name,
    'La Madeleine' as city,
    50.659 as latitude,
    3.07 as longitude,
    23 as elevation,
    'Weather Underground' as data_source,
    'EasyWeatherPro_V5.1.6' as software

union all

select
    'IICHTE19' as station_id,
    'WeerstationBS' as station_name,
    'Ichtegem' as city,
    51.092 as latitude,
    2.999 as longitude,
    15 as elevation,
    'Weather Underground' as data_source,
    'EasyWeatherV1.6.6' as software

union all

select
    station_id,
    station_name,
    station_name as city,
    latitude,
    longitude,
    null::numeric as elevation,
    'InfoClimat' as data_source,
    null::text as software
from {{ ref('stg_infoclimat_stations') }}
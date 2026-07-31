with exploded as (

    select
        jsonb_array_elements(stations) as station
    from public."infoClimat_stations"

)

select
    station ->> 'id' as station_id,
    station ->> 'name' as station_name,
    (station ->> 'latitude')::numeric as latitude,
    (station ->> 'longitude')::numeric as longitude
from exploded
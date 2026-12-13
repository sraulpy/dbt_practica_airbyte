-- Dimensión de ubicaciones donde se mide el clima.
select
    ciudad_id                       as ubicacion_key,
    any_value(ciudad)               as ciudad,
    any_value(pais)                 as pais,
    any_value(latitud)              as latitud,
    any_value(longitud)             as longitud,
    any_value(zona_horaria_seg)     as zona_horaria_seg
from {{ ref('stg_openweather__clima') }}
group by ciudad_id

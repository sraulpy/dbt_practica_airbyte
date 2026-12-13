-- Hechos de mediciones de clima. Grano: una medición por ubicación.
select
    md5(cast(ciudad_id as varchar) || '|' || cast(medido_utc as varchar) || '|' || cast(cargado_en as varchar))
                                                        as medicion_key,
    cast(strftime(medido_local, '%Y%m%d') as integer)   as fecha_key,
    ciudad_id                                           as ubicacion_key,
    condicion_id                                        as condicion_key,
    medido_local,
    temperatura,
    sensacion_termica,
    temp_min,
    temp_max,
    humedad,
    presion,
    viento_velocidad,
    viento_direccion,
    nubosidad,
    visibilidad,
    cargado_en
from {{ ref('stg_openweather__clima') }}

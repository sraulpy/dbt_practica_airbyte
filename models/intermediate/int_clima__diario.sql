-- Resume las mediciones de clima a un registro por ciudad y día.
with clima as (

    select * from {{ ref('stg_openweather__clima') }}

)

select
    ciudad_id,
    any_value(ciudad)                                       as ciudad,
    cast(medido_local as date)                              as fecha,
    cast(strftime(medido_local, '%Y%m%d') as integer)       as fecha_key,
    round(avg(temperatura), 1)                              as temp_promedio,
    max(temp_max)                                           as temp_maxima,
    min(temp_min)                                           as temp_minima,
    round(avg(humedad), 0)                                  as humedad_promedio,
    mode(condicion_descripcion)                             as condicion_predominante,
    count(*)                                                as mediciones
from clima
group by ciudad_id, cast(medido_local as date), cast(strftime(medido_local, '%Y%m%d') as integer)

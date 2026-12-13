-- Test singular: en cada medición, la temperatura mínima no puede superar a la máxima,
-- y la temperatura actual debe estar dentro de ese rango (con 0,5 °C de tolerancia).
select
    ciudad_id,
    medido_local,
    temp_min,
    temperatura,
    temp_max
from {{ ref('stg_openweather__clima') }}
where temp_min > temp_max
   or temperatura < temp_min - 0.5
   or temperatura > temp_max + 0.5

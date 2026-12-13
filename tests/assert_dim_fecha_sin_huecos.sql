-- Test singular: dim_fecha debe tener un registro por cada día entre la primera y la última fecha,
-- sin huecos. Devuelve una fila si la cantidad de días no coincide con el rango.
select
    min(fecha)                              as desde,
    max(fecha)                              as hasta,
    count(*)                                as dias_en_tabla,
    date_diff('day', min(fecha), max(fecha)) + 1 as dias_esperados
from {{ ref('dim_fecha') }}
having count(*) <> date_diff('day', min(fecha), max(fecha)) + 1

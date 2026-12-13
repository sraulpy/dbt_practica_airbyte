-- Dimensión de fecha compartida por fct_articulos y fct_clima: un registro por día,
-- desde la primera hasta la última fecha con artículos o mediciones.
with fechas as (

    select fecha from {{ ref('int_articulos__enriquecidos') }}
    union all
    select fecha from {{ ref('int_clima__diario') }}

),

limites as (

    select min(fecha) as desde, max(fecha) as hasta from fechas

),

calendario as (

    select cast(d as date) as fecha
    from limites, generate_series(desde, hasta, interval 1 day) as t(d)

)

select
    cast(strftime(fecha, '%Y%m%d') as integer)  as fecha_key,
    fecha,
    year(fecha)                                 as anio,
    month(fecha)                                as mes,
    day(fecha)                                  as dia,
    isodow(fecha)                               as dia_semana_num,
    case isodow(fecha)
        when 1 then 'lunes' when 2 then 'martes' when 3 then 'miércoles'
        when 4 then 'jueves' when 5 then 'viernes' when 6 then 'sábado'
        else 'domingo'
    end                                         as dia_semana,
    isodow(fecha) in (6, 7)                     as es_fin_de_semana
from calendario

-- One Big Table: un registro por artículo, con los atributos del medio, la fecha
-- y el clima del mismo día desnormalizados. Lista para tableros, sin uniones.
with articulos as (

    select * from {{ ref('int_articulos__enriquecidos') }}

),

clima as (

    select * from {{ ref('int_clima__diario') }}

)

select
    a.articulo_url,
    a.titulo,
    a.autor,
    a.medio,
    a.dominio,
    a.publicado_local,
    a.fecha,
    year(a.fecha)                   as anio,
    month(a.fecha)                  as mes,
    case isodow(a.fecha)
        when 1 then 'lunes' when 2 then 'martes' when 3 then 'miércoles'
        when 4 then 'jueves' when 5 then 'viernes' when 6 then 'sábado'
        else 'domingo'
    end                             as dia_semana,
    a.hora_publicacion,
    c.ciudad                        as clima_ciudad,
    c.temp_promedio                 as clima_temp_prom,
    c.temp_maxima                   as clima_temp_max,
    c.temp_minima                   as clima_temp_min,
    c.humedad_promedio              as clima_humedad_prom,
    c.condicion_predominante        as clima_condicion,
    c.mediciones                    as clima_mediciones,
    a.cargado_en
from articulos a
left join clima c on c.fecha = a.fecha

-- Agrega a cada artículo las claves de fecha, medio y autor que usan los marts.
with articulos as (

    select * from {{ ref('stg_newsapi__articulos') }}

)

select
    articulo_url,
    titulo,
    autor,
    medio_id,
    medio,
    dominio,
    publicado_local,
    cast(publicado_local as date)                           as fecha,
    cast(strftime(publicado_local, '%Y%m%d') as integer)    as fecha_key,
    hour(publicado_local)                                   as hora_publicacion,
    md5(coalesce(medio_id, '') || '|' || medio)             as medio_key,
    md5(autor)                                              as autor_key,
    cargado_en
from articulos

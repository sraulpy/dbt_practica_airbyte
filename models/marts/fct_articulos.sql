-- Hechos de artículos publicados. Grano: un artículo.
select
    md5(articulo_url)   as articulo_key,
    fecha_key,
    medio_key,
    autor_key,
    articulo_url,
    titulo,
    publicado_local,
    hora_publicacion,
    1                   as cantidad_articulos,
    cargado_en
from {{ ref('int_articulos__enriquecidos') }}

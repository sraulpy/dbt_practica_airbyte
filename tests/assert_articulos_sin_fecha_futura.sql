-- Test singular: ningún artículo puede tener fecha de publicación en el futuro.
-- Devuelve las filas que violan la regla; el test pasa si no devuelve ninguna.
select
    articulo_url,
    publicado_local
from {{ ref('stg_newsapi__articulos') }}
where publicado_local > current_localtimestamp() + interval 1 day

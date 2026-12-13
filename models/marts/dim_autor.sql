-- Dimensión de autores.
select distinct
    autor_key,
    autor
from {{ ref('int_articulos__enriquecidos') }}

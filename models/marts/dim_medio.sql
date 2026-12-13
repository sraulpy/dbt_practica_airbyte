-- Dimensión de medios de comunicación.
select
    medio_key,
    any_value(medio_id)     as medio_id,
    any_value(medio)        as medio,
    min(dominio)            as dominio
from {{ ref('int_articulos__enriquecidos') }}
group by medio_key

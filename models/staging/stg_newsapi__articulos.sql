-- Staging de NewsAPI: renombra, limpia y tipa las columnas. Un registro por artículo.
with fuente as (

    select * from {{ source('airbyte', 'everything') }}

),

renombrado as (

    select
        url                                                     as articulo_url,
        trim(title)                                             as titulo,
        coalesce(nullif(trim(author), ''), 'Sin autor')         as autor,
        source ->> 'id'                                         as medio_id,
        source ->> 'name'                                       as medio,
        regexp_extract(url, 'https?://(?:www\.)?([^/]+)', 1)    as dominio,
        publishedat                                             as publicado_utc,
        publishedat - interval 3 hour                           as publicado_local,  -- hora de Paraguay (UTC-3)
        _airbyte_extracted_at                                   as cargado_en
    from fuente

)

select * from renombrado

-- Staging de OpenWeather: extrae los campos de los JSON y los tipa. Un registro por medición.
with fuente as (

    select * from {{ source('airbyte', 'clima_actual') }}

),

renombrado as (

    select
        id                                                      as ciudad_id,
        name                                                    as ciudad,
        sys ->> 'country'                                       as pais,
        cast(coord ->> 'lat' as double)                         as latitud,
        cast(coord ->> 'lon' as double)                         as longitud,
        timezone                                                as zona_horaria_seg,
        cast(weather -> 0 ->> 'id' as integer)                  as condicion_id,
        weather -> 0 ->> 'main'                                 as condicion_grupo,
        weather -> 0 ->> 'description'                          as condicion_descripcion,
        make_timestamp(cast(dt as bigint) * 1000000)            as medido_utc,
        make_timestamp(cast(dt + timezone as bigint) * 1000000) as medido_local,
        cast(main ->> 'temp' as double)                         as temperatura,
        cast(main ->> 'feels_like' as double)                   as sensacion_termica,
        cast(main ->> 'temp_min' as double)                     as temp_min,
        cast(main ->> 'temp_max' as double)                     as temp_max,
        cast(main ->> 'humidity' as integer)                    as humedad,
        cast(main ->> 'pressure' as integer)                    as presion,
        cast(wind ->> 'speed' as double)                        as viento_velocidad,
        cast(wind ->> 'deg' as integer)                         as viento_direccion,
        cast(clouds ->> 'all' as integer)                       as nubosidad,
        visibility                                              as visibilidad,
        _airbyte_extracted_at                                   as cargado_en
    from fuente

)

select * from renombrado

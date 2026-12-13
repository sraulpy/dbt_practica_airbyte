-- Dimensión de condiciones climáticas (códigos de OpenWeather).
select
    condicion_id                    as condicion_key,
    any_value(condicion_grupo)      as grupo,
    any_value(condicion_descripcion) as descripcion
from {{ ref('stg_openweather__clima') }}
group by condicion_id

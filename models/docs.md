{% docs __overview__ %}
# dbt_practica_airbyte

Proyecto dbt que transforma los datos que **Airbyte** cargó en **MotherDuck** (base `practica_airbyte`):

- **NewsAPI** → `main.everything`: artículos sobre Paraguay.
- **OpenWeather** → `main.clima_actual`: clima actual de Asunción (conector propio del Connector Builder).

## Capas

| Capa | Esquema | Contenido |
|---|---|---|
| Staging | `staging` | Limpieza y tipado de cada fuente (vistas) |
| Intermediate | `intermediate` | Claves y agregados reutilizables (vistas) |
| Marts | `marts` | Star Schema (`dim_*`, `fct_*`) y OBT (`obt_noticias_clima`) (tablas) |

## Calidad de datos

- Tests genéricos de dbt: `not_null`, `unique`, `accepted_values`, `relationships`.
- Tests de **dbt-expectations**: rangos de valores, expresiones regulares, longitud de texto, unicidad compuesta y conteo de filas.
- Tests singulares en la carpeta `tests/`.
{% enddocs %}

{% docs fecha_key %}
Clave de fecha con formato AAAAMMDD (por ejemplo, 20261213). Referencia a `dim_fecha`.
{% enddocs %}

{% docs publicado_local %}
Fecha y hora de publicación del artículo en hora de Paraguay (UTC-3).
{% enddocs %}

{% docs cargado_en %}
Momento en que Airbyte extrajo el registro (`_airbyte_extracted_at`).
{% enddocs %}

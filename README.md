# dbt_practica_airbyte

Proyecto dbt que transforma los datos cargados por **Airbyte** en **MotherDuck** (base `practica_airbyte`):

- **NewsAPI** → tabla cruda `main.everything` (artículos sobre Paraguay)
- **OpenWeather** → tabla cruda `main.clima_actual` (clima actual de Asunción, conector propio del Connector Builder)

## Capas y modelos

| Capa | Esquema | Materialización | Modelos |
|---|---|---|---|
| Sources | `main` | — | `airbyte.everything`, `airbyte.clima_actual` (`models/staging/_sources.yml`) |
| Staging | `staging` | view | `stg_newsapi__articulos`, `stg_openweather__clima` |
| Intermediate | `intermediate` | view | `int_articulos__enriquecidos`, `int_clima__diario` |
| Marts | `marts` | table | Star Schema: `dim_fecha`, `dim_medio`, `dim_autor`, `dim_ubicacion`, `dim_condicion`, `fct_articulos`, `fct_clima` · OBT: `obt_noticias_clima` |

```
sources (Airbyte)          staging                      intermediate                  marts
everything     ──▶ stg_newsapi__articulos ──▶ int_articulos__enriquecidos ──▶ dim_medio, dim_autor, fct_articulos
                                                                          ╲──▶ dim_fecha, obt_noticias_clima
clima_actual   ──▶ stg_openweather__clima ──▶ int_clima__diario ─────────╱
                                          ╲──▶ dim_ubicacion, dim_condicion, fct_clima
```

## Calidad de datos y documentación

| Tipo de test | Cantidad | Ejemplos |
|---|---|---|
| Genéricos de dbt | 48 | `not_null`, `unique`, `accepted_values`, `relationships` |
| dbt-expectations | 8 | rangos de temperatura (−20 a 50 °C) y humedad (0 a 100 %), URL con regex `^https?://`, longitud de títulos, unicidad compuesta de `(ciudad_id, fecha)`, conteo de filas de `fct_articulos` y misma cantidad de filas entre la OBT y `fct_articulos` |
| Singulares (`tests/`) | 3 | sin artículos con fecha futura, `temp_min <= temperatura <= temp_max`, `dim_fecha` sin huecos |

También hay control de frescura de las fuentes (`loaded_at_field: _airbyte_extracted_at`). Todos los modelos y sus columnas clave están documentados en los archivos `_*.yml`, con bloques reutilizables en `models/docs.md`, que además definen la página de inicio de `dbt docs`.

## Requisitos

- Python 3.10 o superior
- `pip install dbt-duckdb`
- Paquete [dbt-expectations](https://hub.getdbt.com/metaplane/dbt_expectations/latest/) (se instala con `dbt deps`)
- Un token de MotherDuck (Settings → Access Tokens)

## Uso (Windows PowerShell)

```powershell
cd dbt_practica_airbyte
$env:MOTHERDUCK_TOKEN = "tu_token"      # el token no se guarda en el repositorio

dbt deps                  # instala dbt-expectations (packages.yml)
dbt debug                 # verifica la conexión
dbt source freshness      # frescura de las tablas de Airbyte
dbt build                 # crea los modelos y corre los tests
dbt docs generate
dbt docs serve            # abre la documentación y el DAG en http://localhost:8080
```

`profiles.yml` está en la raíz del proyecto y lee el token desde la variable de entorno `MOTHERDUCK_TOKEN`.

## DAG (dbt docs)

![DAG del proyecto](docs/dag.png)

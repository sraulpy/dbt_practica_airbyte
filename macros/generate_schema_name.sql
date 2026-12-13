{#
  Usa el nombre de esquema configurado (staging, intermediate, marts) tal cual,
  en lugar del comportamiento por defecto de dbt (<esquema_target>_<esquema>).
#}
{% macro generate_schema_name(custom_schema_name, node) -%}
    {%- if custom_schema_name is none -%}
        {{ target.schema }}
    {%- else -%}
        {{ custom_schema_name | trim }}
    {%- endif -%}
{%- endmacro %}

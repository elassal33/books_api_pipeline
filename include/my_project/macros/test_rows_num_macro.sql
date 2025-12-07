{% macro test_rows_num_macro(map, schema_name) %}

{% for table_name, expected_count in map.items() %}
SELECT' {{table_name}}' AS table_name,
       {{ expected_count }} AS expected_count,
       COUNT(*) AS actual_count,
    FROM {{ source(schema_name, table_name) }}
HAVING COUNT(*) < {{ expected_count }}
{% if not loop.last %} UNION ALL {% endif %}

{% endfor %}
{% endmacro %}
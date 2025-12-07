{% macro list_to_string(column_name) %}
 trim(replace(replace( replace({{column_name}},']',''),'[',''   ),'''',''))   as {{column_name}}
{% endmacro %}
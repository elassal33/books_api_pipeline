{% set expected_counts = {
  'customers': 100,
  'employees': 101,
  'stores': 10
} %}
{{ test_rows_num_macro(expected_counts, 'landing' )}}
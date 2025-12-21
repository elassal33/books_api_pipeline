{{ config(
    materialized='table',
    schema='CONSUMPTION'
) }}

select distinct
    language
from {{ ref('fact_author_books') }}

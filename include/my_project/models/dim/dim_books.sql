{{ config(
    materialized='table',
    schema='CONSUMPTION'
) }}

select distinct
    title,
    first_publish_year,
    edition_count,
    language,
    ebook_access
from {{ ref('fact_author_books') }}
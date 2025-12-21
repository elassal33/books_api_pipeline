{{ config(
    materialized='incremental',
    schema='CONSUMPTION',
    incremental_strategy='merge',
    unique_key=['author','title']
) }}

select
    author,
    title,
    first_publish_year,
    edition_count,
    language,
    ebook_access
from {{ ref('books_stg_authors') }}
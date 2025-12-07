{{ config(
    materialized='view',
    schema='STAGING'
) }}

with authors as (
    select 
        title,
        trim(value) as author,
        first_publish_year,
        edition_count,
        language,
        ebook_access
    from {{ ref('books_stg') }},
         table(flatten(input => split(author_name, ',')))
)

select *
from authors

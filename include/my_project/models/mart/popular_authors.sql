{{ config(
    materialized='table',
    schema='CONSUMPTION'
) }}
with author_counts as (
    select 
        author,
        count(distinct title) as book_count
    from {{ ref('books_stg_authors') }}
    group by author
)
select 
    author,
    book_count
from author_counts
order by book_count desc
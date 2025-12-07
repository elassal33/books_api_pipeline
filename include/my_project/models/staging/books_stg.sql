{{ config(
    materialized='view',
    schema='STAGING'
) }}
with books as(select title,author_name,first_publish_year,
edition_count,language,ebook_access
 from {{ source('landing', 'books') }}) 
 select title,
        {{ list_to_string('author_name') }},
      try_cast(
    nullif(nullif(lower(first_publish_year), 'nan'), '') 
    as integer
) as first_publish_year,
cast(case 
when  lower(edition_count)='nan' then 0
when trim(edition_count)='' then 0
when edition_count is null then 0
else edition_count
 end  as integer) 
 as  edition_count,
        {{ list_to_string('language') }},
        ebook_access
        from books
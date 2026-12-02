SELECT DISTINCT ON (isbn)
    isbn,
    title,
    author,
    release_year,
    publisher
FROM {{ ref('stg_books') }}
ORDER BY isbn
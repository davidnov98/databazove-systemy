SELECT
    NULLIF(TRIM(isbn), '') AS isbn,
    NULLIF(TRIM(title), '') AS title,
    NULLIF(TRIM(author), '') AS author,

    CASE
        WHEN TRIM(release_year) ~ '^[0-9]{4}$'
        THEN TRIM(release_year)::INT
        ELSE NULL
    END AS release_year,

    NULLIF(TRIM(publisher), '') AS publisher

FROM {{ source('bronze', 'books') }}

WHERE
    NULLIF(TRIM(isbn), '') IS NOT NULL
    AND NULLIF(TRIM(title), '') IS NOT NULL
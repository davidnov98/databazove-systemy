SELECT
    NULLIF(TRIM(isbn), '')     AS isbn,
    userid::INT                AS user_id,
    rating::NUMERIC(10,2)      AS rating,
    timestamp::TIMESTAMP       AS rated_at

FROM {{ source('bronze', 'ratings') }}

WHERE
    NULLIF(TRIM(isbn), '') IS NOT NULL
    AND userid IS NOT NULL
    AND timestamp IS NOT NULL
    AND rating BETWEEN 1 AND 5
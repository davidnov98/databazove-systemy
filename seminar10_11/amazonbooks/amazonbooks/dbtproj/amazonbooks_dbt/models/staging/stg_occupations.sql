SELECT
    occupationId::INT AS occupation_id,
    NULLIF(TRIM(name), '') AS occupation_name

FROM {{ source('bronze', 'occupations') }}

WHERE
    occupationId IS NOT NULL
    AND NULLIF(TRIM(name), '') IS NOT NULL
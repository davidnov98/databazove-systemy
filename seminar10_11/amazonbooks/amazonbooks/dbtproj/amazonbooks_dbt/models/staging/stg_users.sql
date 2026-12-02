SELECT
    userId::INT AS user_id,

    NULLIF(TRIM(fName), '') AS first_name,
    NULLIF(TRIM(lName), '') AS last_name,

    CASE
        WHEN age BETWEEN 1 AND 120
        THEN age
        ELSE NULL
    END AS age,

    CASE
        WHEN LOWER(TRIM(gender)) IN ('m', 'male')
            THEN 'male'
        WHEN LOWER(TRIM(gender)) IN ('f', 'female')
            THEN 'female'
        ELSE NULL
    END AS gender,

    occupationId::INT AS occupation_id,
    educationId::INT AS education_id

FROM {{ source('bronze', 'users') }}

WHERE
    userId IS NOT NULL
    AND NULLIF(TRIM(fName), '') IS NOT NULL
    AND NULLIF(TRIM(lName), '') IS NOT NULL
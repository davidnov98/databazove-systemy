SELECT
    educationId::INT AS education_id,
    NULLIF(TRIM(name), '') AS education_level

FROM {{ source('bronze', 'education_levels') }}

WHERE
    educationId IS NOT NULL
    AND NULLIF(TRIM(name), '') IS NOT NULL
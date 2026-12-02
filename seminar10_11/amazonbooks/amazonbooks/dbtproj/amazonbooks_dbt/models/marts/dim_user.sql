SELECT
    u.user_id,
    u.first_name,
    u.last_name,
    u.age,
    COALESCE(u.gender, 'unknown')               AS gender,
    COALESCE(o.occupation_name, 'unknown')      AS occupation,
    COALESCE(e.education_level, 'unknown')      AS education_level
FROM {{ ref('stg_users') }} u
LEFT JOIN {{ ref('stg_occupations') }}     o ON o.occupation_id = u.occupation_id
LEFT JOIN {{ ref('stg_education_levels') }} e ON e.education_id = u.education_id
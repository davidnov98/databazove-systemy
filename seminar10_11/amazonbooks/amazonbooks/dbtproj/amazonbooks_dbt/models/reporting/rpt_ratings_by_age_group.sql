SELECT
    CASE
        WHEN u.age IS NULL THEN 'unknown'
        WHEN u.age < 18    THEN 'Under 18'
        WHEN u.age < 25    THEN '18-24'
        WHEN u.age < 35    THEN '25-34'
        WHEN u.age < 45    THEN '35-44'
        WHEN u.age < 55    THEN '45-54'
        ELSE '55+'
    END                                AS age_group,
    COUNT(*)                           AS rating_count,
    ROUND(AVG(f.rating), 2)            AS avg_rating,
    COUNT(DISTINCT u.user_id)          AS users
FROM {{ ref('fact_rating') }} f
JOIN {{ ref('dim_user') }} u ON u.user_id = f.dim_user_user_id
GROUP BY 1
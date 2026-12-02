SELECT
    u.education_level,
    COUNT(*)                           AS rating_count,
    ROUND(AVG(f.rating), 2)            AS avg_rating,
    COUNT(DISTINCT u.user_id)          AS users
FROM {{ ref('fact_rating') }} f
JOIN {{ ref('dim_user') }} u ON u.user_id = f.dim_user_user_id
GROUP BY u.education_level
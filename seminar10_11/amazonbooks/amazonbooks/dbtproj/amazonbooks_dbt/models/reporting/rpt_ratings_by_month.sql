SELECT
    MAKE_DATE(d.year, d.month, 1)      AS rating_month,
    COUNT(*)                           AS rating_count,
    ROUND(AVG(f.rating), 2)            AS avg_rating,
    COUNT(DISTINCT f.dim_user_user_id) AS active_users
FROM {{ ref('fact_rating') }} f
JOIN {{ ref('dim_date') }} d ON d.date_id = f.dim_date_date_id
GROUP BY MAKE_DATE(d.year, d.month, 1)
Nakoľko vek, occupation, a education level sa budú časom meniť použil by som SCD2.
Pri ostatných tabuľkách stačí SCD1.

Pre spustenie je potrebný súbor books_clean.csv nakoľko originálny súbor books.csv obsahoval neplatné znaky a tak súbor
nešlo importnúť do postgres
https://github.com/davidnov98/databazove-systemy/tree/main/seminar10_11/amazonbooks/amazonbooks/dbtproj/amazonbooks_dbt/ingestion/data

Rating by age group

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

----------------------------------------------------------------
Ratings by month
SELECT
    MAKE_DATE(d.year, d.month, 1)      AS rating_month,
    COUNT(*)                           AS rating_count,
    ROUND(AVG(f.rating), 2)            AS avg_rating,
    COUNT(DISTINCT f.dim_user_user_id) AS active_users
FROM {{ ref('fact_rating') }} f
JOIN {{ ref('dim_date') }} d ON d.date_id = f.dim_date_date_id
GROUP BY MAKE_DATE(d.year, d.month, 1)

----------------------------------------------------------------
Ratings by education level

SELECT
    u.education_level,
    COUNT(*)                           AS rating_count,
    ROUND(AVG(f.rating), 2)            AS avg_rating,
    COUNT(DISTINCT u.user_id)          AS users
FROM {{ ref('fact_rating') }} f
JOIN {{ ref('dim_user') }} u ON u.user_id = f.dim_user_user_id
GROUP BY u.education_level
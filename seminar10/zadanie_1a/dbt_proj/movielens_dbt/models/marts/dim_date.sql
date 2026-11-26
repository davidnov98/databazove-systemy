SELECT
    TO_CHAR(d, 'YYYYMMDD')::INT        AS date_id,
    d                                  AS date,
    EXTRACT(YEAR FROM d)::INT          AS year,
    EXTRACT(QUARTER FROM d)::INT       AS quarter,
    EXTRACT(MONTH FROM d)::INT         AS month,
    TRIM(TO_CHAR(d, 'Month'))          AS month_name,
    EXTRACT(DAY FROM d)::INT           AS day,
    EXTRACT(ISODOW FROM d)::INT        AS day_of_week,
    TRIM(TO_CHAR(d, 'Day'))            AS day_name,
    EXTRACT(ISODOW FROM d) IN (6, 7)   AS is_weekend
FROM (
    SELECT DISTINCT rated_at::DATE AS d
    FROM {{ ref('stg_ratings') }}
) dates
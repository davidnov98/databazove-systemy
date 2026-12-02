SELECT
    TO_CHAR(dates.d, 'YYYYMMDD')::INT        AS date_id,
    dates.d                                  AS date,
    EXTRACT(DAY FROM dates.d)::INT           AS day,
    EXTRACT(MONTH FROM dates.d)::INT         AS month,
    EXTRACT(QUARTER FROM dates.d)::INT       AS quarter,
    EXTRACT(YEAR FROM dates.d)::INT          AS year
FROM (
    SELECT DISTINCT rated_at::DATE AS d
    FROM {{ ref('stg_ratings') }}
) dates
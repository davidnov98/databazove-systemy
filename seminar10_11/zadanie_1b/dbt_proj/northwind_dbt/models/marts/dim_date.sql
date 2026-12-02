SELECT
    TO_CHAR(dates.d, 'YYYYMMDD')::INT        AS iddim_date,
    EXTRACT(DAY FROM dates.d)::INT           AS day,
    EXTRACT(ISODOW FROM dates.d)::INT        AS weekday,
    EXTRACT(YEAR FROM dates.d)::INT          AS year,
    EXTRACT(WEEK FROM dates.d)::INT          AS week,
    m.idsdim_month                           AS sdim_month_idsdim_month,
    q.idsdim_quarter                         AS sdim_quarter_idsdim_quarter
FROM (
    SELECT DISTINCT order_date AS d
    FROM {{ ref('stg_orders') }}
) dates
JOIN {{ ref('sdim_month') }}   m ON m.month   = EXTRACT(MONTH FROM dates.d)::INT
JOIN {{ ref('sdim_quarter') }} q ON q.quarter = EXTRACT(QUARTER FROM dates.d)::INT
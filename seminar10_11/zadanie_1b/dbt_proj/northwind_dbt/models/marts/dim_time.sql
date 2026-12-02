SELECT
    (EXTRACT(HOUR FROM times.t)::INT * 10000
     + EXTRACT(MINUTE FROM times.t)::INT * 100
     + EXTRACT(SECOND FROM times.t)::INT)    AS iddim_time,
    EXTRACT(SECOND FROM times.t)::INT        AS second,
    EXTRACT(MINUTE FROM times.t)::INT        AS minute,
    h.idsdim_hour                            AS sdim_hour_idsdim_hour
FROM (
    SELECT DISTINCT order_time AS t
    FROM {{ ref('stg_orders') }}
) times
JOIN {{ ref('sdim_hour') }} h ON h.hour = EXTRACT(HOUR FROM times.t)::INT
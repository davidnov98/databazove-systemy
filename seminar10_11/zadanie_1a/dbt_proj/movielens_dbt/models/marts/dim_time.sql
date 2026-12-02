SELECT
    TO_CHAR(t, 'HH24MISS')::INT        AS time_id,
    t::TIME                            AS time,
    EXTRACT(HOUR FROM t)::INT          AS hour,
    EXTRACT(MINUTE FROM t)::INT        AS minute,
    EXTRACT(SECOND FROM t)::INT        AS second,
    CASE
        WHEN EXTRACT(HOUR FROM t) BETWEEN 5 AND 11  THEN 'morning'
        WHEN EXTRACT(HOUR FROM t) BETWEEN 12 AND 16 THEN 'afternoon'
        WHEN EXTRACT(HOUR FROM t) BETWEEN 17 AND 20 THEN 'evening'
        ELSE 'night'
    END                                AS part_of_day
FROM GENERATE_SERIES(
    TIMESTAMP '2000-01-01 00:00:00',
    TIMESTAMP '2000-01-01 23:59:59',
    INTERVAL '1 second'
) AS t
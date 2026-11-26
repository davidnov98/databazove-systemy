SELECT
    h.hour_value                                         AS idsdim_hour,
    h.hour_value                                         AS hour,
    CASE WHEN h.hour_value % 12 = 0 THEN 12
         ELSE h.hour_value % 12 END                      AS hour_12,
    CASE WHEN h.hour_value < 12 THEN 'AM' ELSE 'PM' END  AS am_pm,
    dp.idsdim_day_part                                   AS sdim_day_part_idsdim_day_part
FROM (
    SELECT
        hour_value,
        CASE
            WHEN hour_value < 6  THEN 'Night'
            WHEN hour_value < 12 THEN 'Morning'
            WHEN hour_value < 18 THEN 'Afternoon'
            ELSE 'Evening'
        END AS part_of_day
    FROM GENERATE_SERIES(0, 23) AS hour_value
) h
JOIN {{ ref('sdim_day_part') }} dp ON dp.part_of_day = h.part_of_day
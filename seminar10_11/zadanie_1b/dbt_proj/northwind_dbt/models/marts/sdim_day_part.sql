SELECT
    p.part_id          AS idsdim_day_part,
    p.part_name        AS part_of_day
FROM (
    VALUES (1, 'Night'), (2, 'Morning'), (3, 'Afternoon'), (4, 'Evening')
) AS p (part_id, part_name)
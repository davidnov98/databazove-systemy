SELECT
    q.quarter_number   AS idsdim_quarter,
    q.quarter_number   AS quarter,
    q.quarter_label    AS quarter_label
FROM (
    VALUES (1, 'Q1'), (2, 'Q2'), (3, 'Q3'), (4, 'Q4')
) AS q (quarter_number, quarter_label)
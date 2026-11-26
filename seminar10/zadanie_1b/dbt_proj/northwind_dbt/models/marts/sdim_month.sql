SELECT
    m.month_number     AS idsdim_month,
    m.month_number     AS month,
    m.month_name       AS month_name
FROM (
    VALUES
        (1, 'January'), (2, 'February'), (3, 'March'), (4, 'April'),
        (5, 'May'), (6, 'June'), (7, 'July'), (8, 'August'),
        (9, 'September'), (10, 'October'), (11, 'November'), (12, 'December')
) AS m (month_number, month_name)
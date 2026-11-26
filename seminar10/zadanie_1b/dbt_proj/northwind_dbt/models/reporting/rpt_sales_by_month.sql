SELECT
    MAKE_DATE(d.year, m.month, 1)      AS sales_month,
    COUNT(*)                           AS order_lines,
    SUM(f.quantity)                    AS total_quantity,
    ROUND(SUM(f.sales_amount), 2)      AS total_sales
FROM {{ ref('fact_orders') }} f
JOIN {{ ref('dim_date') }}   d ON d.iddim_date   = f.dim_date_iddim_date
JOIN {{ ref('sdim_month') }} m ON m.idsdim_month = d.sdim_month_idsdim_month
GROUP BY MAKE_DATE(d.year, m.month, 1)
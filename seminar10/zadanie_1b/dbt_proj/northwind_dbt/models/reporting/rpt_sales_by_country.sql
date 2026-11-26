SELECT
    co.country_name,
    COUNT(DISTINCT f.dim_customer_iddim_customer)  AS customers,
    SUM(f.quantity)                                AS total_quantity,
    ROUND(SUM(f.sales_amount), 2)                  AS total_sales
FROM {{ ref('fact_orders') }} f
JOIN {{ ref('dim_customer') }} c  ON c.iddim_customer   = f.dim_customer_iddim_customer
JOIN {{ ref('sdim_country') }} co ON co.idsdim_country = c.sdim_country_idsdim_country
GROUP BY co.country_name
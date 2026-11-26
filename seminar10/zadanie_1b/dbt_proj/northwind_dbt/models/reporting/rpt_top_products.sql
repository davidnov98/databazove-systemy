SELECT
    p.iddim_product                    AS product_id,
    p.product_name,
    SUM(f.quantity)                    AS total_quantity,
    ROUND(SUM(f.sales_amount), 2)      AS total_sales
FROM {{ ref('fact_orders') }} f
JOIN {{ ref('dim_product') }} p ON p.iddim_product = f.dim_product_iddim_product
GROUP BY p.iddim_product, p.product_name
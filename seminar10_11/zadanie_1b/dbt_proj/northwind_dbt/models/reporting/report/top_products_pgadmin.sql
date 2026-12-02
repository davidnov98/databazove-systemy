SELECT product_name, total_sales
FROM dbt_reporting.rpt_top_products
ORDER BY total_sales DESC
LIMIT 10;
-- Active: 1790669352760@@127.0.0.1@5432@northwind_dbt
SELECT
    c.customer_id                AS iddim_customer,
    c.customer_name,
    c.contact_name,
    c.address,
    co.idsdim_country            AS sdim_country_idsdim_country,
    ci.idsdim_city               AS sdim_city_idsdim_city
FROM {{ ref('stg_customers') }} c
LEFT JOIN {{ ref('sdim_country') }} co ON co.country_name = c.country
LEFT JOIN {{ ref('sdim_city') }}    ci ON ci.city_name    = c.city
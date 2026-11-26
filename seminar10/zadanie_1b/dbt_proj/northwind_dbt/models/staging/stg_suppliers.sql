SELECT
    TRIM(supplierid)::INT      AS supplier_id,
    TRIM(suppliername)         AS supplier_name,
    TRIM(contactname)          AS contact_name,
    TRIM(city)                 AS city,
    TRIM(country)              AS country
FROM {{ source('bronze', 'suppliers') }}
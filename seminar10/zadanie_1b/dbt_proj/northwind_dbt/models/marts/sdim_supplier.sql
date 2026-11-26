SELECT
    ROW_NUMBER() OVER (ORDER BY supplier_id)::INT AS idsdim_supplier,
    supplier_name,
    contact_name,
    city,
    country
FROM {{ ref('stg_suppliers') }}
SELECT
    p.product_id                 AS iddim_product,
    p.product_name,
    p.price                      AS product_unit,
    ca.idsdim_category           AS sdim_category_idsdim_category,
    su.idsdim_supplier           AS sdim_supplier_idsdim_supplier
FROM {{ ref('stg_products') }} p
LEFT JOIN {{ ref('stg_categories') }} sc ON sc.category_id = p.category_id
LEFT JOIN {{ ref('sdim_category') }}  ca ON ca.category_name = sc.category_name
LEFT JOIN {{ ref('stg_suppliers') }}  ss ON ss.supplier_id = p.supplier_id
LEFT JOIN {{ ref('sdim_supplier') }}  su ON su.supplier_name = ss.supplier_name
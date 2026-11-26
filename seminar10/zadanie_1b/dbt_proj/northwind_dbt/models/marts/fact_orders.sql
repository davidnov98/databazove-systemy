SELECT
    ROW_NUMBER() OVER (ORDER BY od.order_detail_id)::INT   AS idfact_orders,
    od.quantity,
    p.unit                                                 AS product_unit,
    od.quantity * p.price                                  AS sales_amount,
    dc.iddim_customer                                      AS dim_customer_iddim_customer,
    dt.iddim_time                                          AS dim_time_iddim_time,
    dd.iddim_date                                          AS dim_date_iddim_date,
    dp.iddim_product                                       AS dim_product_iddim_product,
    de.iddim_employee                                      AS dim_employee_iddim_employee,
    ds.iddim_shipper                                       AS dim_shipper_iddim_shipper
FROM {{ ref('stg_orderdetails') }} od
JOIN {{ ref('stg_orders') }}   o ON o.order_id   = od.order_id
JOIN {{ ref('stg_products') }} p ON p.product_id = od.product_id
LEFT JOIN {{ ref('dim_customer') }} dc ON dc.iddim_customer = o.customer_id
LEFT JOIN {{ ref('dim_time') }}     dt ON dt.iddim_time =
        EXTRACT(HOUR FROM o.order_time)::INT * 10000
      + EXTRACT(MINUTE FROM o.order_time)::INT * 100
      + EXTRACT(SECOND FROM o.order_time)::INT
LEFT JOIN {{ ref('dim_date') }}     dd ON dd.iddim_date = TO_CHAR(o.order_date, 'YYYYMMDD')::INT
LEFT JOIN {{ ref('dim_product') }}  dp ON dp.iddim_product = od.product_id
LEFT JOIN {{ ref('dim_employee') }} de ON de.iddim_employee = o.employee_id
LEFT JOIN {{ ref('dim_shipper') }}  ds ON ds.iddim_shipper = o.shipper_id
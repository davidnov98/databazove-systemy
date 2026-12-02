SELECT
    TRIM(orderid)::INT                          AS order_id,
    TRIM(customerid)::INT                       AS customer_id,
    TRIM(employeeid)::INT                       AS employee_id,
    TRIM(shipperid)::INT                        AS shipper_id,
    TRIM(orderdate)::TIMESTAMP                  AS order_datetime,
    TRIM(orderdate)::TIMESTAMP::DATE            AS order_date,
    TRIM(orderdate)::TIMESTAMP::TIME            AS order_time
FROM {{ source('bronze', 'orders') }}
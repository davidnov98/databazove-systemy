SELECT
    TRIM(shipperid)::INT       AS shipper_id,
    TRIM(shippername)          AS shipper_name
FROM {{ source('bronze', 'shippers') }}
SELECT
    shipper_id                   AS iddim_shipper,
    shipper_name
FROM {{ ref('stg_shippers') }}
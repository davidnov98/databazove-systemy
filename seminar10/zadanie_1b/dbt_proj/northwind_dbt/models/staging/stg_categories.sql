SELECT
    TRIM(categoryid)::INT      AS category_id,
    TRIM(categoryname)         AS category_name
FROM {{ source('bronze', 'categories') }}
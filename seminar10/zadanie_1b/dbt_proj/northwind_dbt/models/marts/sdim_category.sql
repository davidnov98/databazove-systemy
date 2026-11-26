SELECT
    ROW_NUMBER() OVER (ORDER BY category_id)::INT AS idsdim_category,
    category_name
FROM {{ ref('stg_categories') }}
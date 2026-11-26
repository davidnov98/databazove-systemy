SELECT
    employee_id                  AS iddim_employee,
    first_name,
    last_name,
    birthdate::DATE              AS birthdate
FROM {{ ref('stg_employees') }}
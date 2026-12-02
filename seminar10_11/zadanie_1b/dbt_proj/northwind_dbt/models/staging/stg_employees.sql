SELECT
    TRIM(employeeid)::INT                    AS employee_id,
    TRIM(firstname)                          AS first_name,
    TRIM(lastname)                           AS last_name,
    NULLIF(TRIM(birthdate), '')::TIMESTAMP   AS birthdate
FROM {{ source('bronze', 'employees') }}
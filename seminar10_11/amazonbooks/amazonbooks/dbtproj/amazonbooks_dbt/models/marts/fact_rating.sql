SELECT
    ROW_NUMBER() OVER (ORDER BY r.rated_at, r.user_id, r.isbn)::INT AS rating_id,
    r.rating,
    u.user_id                                   AS dim_user_user_id,
    b.isbn                                      AS dim_book_isbn,
    d.date_id                                   AS dim_date_date_id
FROM {{ ref('stg_ratings') }} r
JOIN {{ ref('dim_user') }} u ON u.user_id = r.user_id
JOIN {{ ref('dim_book') }} b ON b.isbn    = r.isbn
JOIN {{ ref('dim_date') }} d ON d.date_id = TO_CHAR(r.rated_at, 'YYYYMMDD')::INT
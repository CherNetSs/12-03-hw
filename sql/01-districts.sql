SELECT DISTINCT district
FROM address
WHERE REGEXP_LIKE(district, '^K[^[:space:]]*a$', 'c')
ORDER BY district;

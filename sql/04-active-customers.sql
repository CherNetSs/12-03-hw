SELECT customer_id,
       REPLACE(LOWER(first_name), 'll', 'pp') AS first_name,
       LOWER(last_name) AS last_name
FROM customer
WHERE active = 1
  AND LOWER(first_name) IN ('kelly', 'willie')
ORDER BY customer_id;

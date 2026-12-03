WITH email_parts AS (
    SELECT customer_id,
           SUBSTRING_INDEX(email, '@', 1) AS email_name,
           SUBSTRING_INDEX(email, '@', -1) AS email_domain
    FROM customer
)
SELECT CONCAT(UPPER(LEFT(email_name, 1)), LOWER(SUBSTRING(email_name, 2))) AS email_name,
       CONCAT(UPPER(LEFT(email_domain, 1)), LOWER(SUBSTRING(email_domain, 2))) AS email_domain
FROM email_parts
ORDER BY customer_id;

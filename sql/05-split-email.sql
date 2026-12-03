SELECT SUBSTRING_INDEX(email, '@', 1) AS email_name,
       SUBSTRING_INDEX(email, '@', -1) AS email_domain
FROM customer
ORDER BY customer_id;

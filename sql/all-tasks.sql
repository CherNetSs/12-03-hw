-- Задание 1. Уникальные районы на K без пробелов
SELECT DISTINCT district
FROM address
WHERE REGEXP_LIKE(district, '^K[^[:space:]]*a$', 'c')
ORDER BY district;

-- Задание 2. Платежи с 15 по 18 июня 2005 года
SELECT *
FROM payment
WHERE payment_date >= '2005-06-15'
  AND payment_date < '2005-06-19'
  AND amount > 10.00
ORDER BY payment_date, payment_id;

-- Задание 3. Пять самых поздних аренд
SELECT *
FROM rental
ORDER BY rental_date DESC, rental_id DESC
LIMIT 5;

-- Задание 4. Активные покупатели Kelly и Willie
SELECT customer_id,
       REPLACE(LOWER(first_name), 'll', 'pp') AS first_name,
       LOWER(last_name) AS last_name
FROM customer
WHERE active = 1
  AND LOWER(first_name) IN ('kelly', 'willie')
ORDER BY customer_id;

-- Задание 5*. Разделение email
SELECT SUBSTRING_INDEX(email, '@', 1) AS email_name,
       SUBSTRING_INDEX(email, '@', -1) AS email_domain
FROM customer
ORDER BY customer_id;

-- Задание 6*. Приведение частей email к нужному регистру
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

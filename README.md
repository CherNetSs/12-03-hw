# Домашнее задание к занятию «SQL. Часть 1»

**Чернецов Артем**

Все запросы выполнены в существующей базе Sakila на MySQL 8.0.46 под `sys_temp`. [Все шесть запросов в одном файле](sql/all-tasks.sql).

## Задание 1

Получить уникальные названия районов, которые начинаются с латинской `K`, заканчиваются на `a` и не содержат пробельных символов.

```sql
SELECT DISTINCT district
FROM address
WHERE REGEXP_LIKE(district, '^K[^[:space:]]*a$', 'c')
ORDER BY district;
```

`DISTINCT` убирает повторы. `REGEXP_LIKE` проверяет всё значение, а флаг `c` учитывает регистр. Получено **7 строк**, включая `Kütahya`.

[SQL-файл](sql/01-districts.sql)

![Результат задания 1](img/01-districts.png)

## Задание 2

Получить платежи за 15–18 июня 2005 года включительно на сумму больше 10.00.

```sql
SELECT *
FROM payment
WHERE payment_date >= '2005-06-15'
  AND payment_date < '2005-06-19'
  AND amount > 10.00
ORDER BY payment_date, payment_id;
```

Нижняя граница включена, а верхняя поставлена на начало 19 июня. Так в результат входит весь день 18 июня, включая время после полуночи. Получено **7 строк**.

[SQL-файл](sql/02-payments.sql)

![Результат задания 2](img/02-payments.png)

## Задание 3

Вывести пять самых поздних записей об аренде фильмов.

```sql
SELECT *
FROM rental
ORDER BY rental_date DESC, rental_id DESC
LIMIT 5;
```

`ORDER BY rental_date DESC` ставит новые записи первыми. При одинаковой дате порядок задаёт `rental_id DESC`. `LIMIT 5` оставляет **5 строк**.

[SQL-файл](sql/03-latest-rentals.sql)

![Результат задания 3](img/03-latest-rentals.png)

## Задание 4

Одним запросом выбрать активных покупателей по имени Kelly или Willie, привести имя и фамилию к нижнему регистру и заменить `ll` на `pp` в имени.

```sql
SELECT customer_id,
       REPLACE(LOWER(first_name), 'll', 'pp') AS first_name,
       LOWER(last_name) AS last_name
FROM customer
WHERE active = 1
  AND LOWER(first_name) IN ('kelly', 'willie')
ORDER BY customer_id;
```

`active = 1` отбирает активных покупателей. `LOWER` меняет регистр, а `REPLACE` преобразует имена в `keppy` и `wippie`. Получено **4 строки**. Исходные имена и фамилии сверены до и после выполнения.

[SQL-файл](sql/04-active-customers.sql)

![Результат задания 4](img/04-active-customers.png)

## Задание 5*

Разделить email каждого покупателя на часть до `@` и домен после `@`.

```sql
SELECT SUBSTRING_INDEX(email, '@', 1) AS email_name,
       SUBSTRING_INDEX(email, '@', -1) AS email_domain
FROM customer
ORDER BY customer_id;
```

`SUBSTRING_INDEX` с параметром `1` берёт часть слева от `@`, а с `-1` — часть справа. Запрос вернул **599 строк**. На снимке показано начало результата. Части адресов до @ скрыты в публичных снимках.

[SQL-файл](sql/05-split-email.sql)

![Результат задания 5](img/05-split-email.png)

## Задание 6*

Сделать первую букву каждой части email заглавной, а остальные перевести в нижний регистр.

```sql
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
```

CTE `email_parts` разделяет адрес. `UPPER` меняет регистр первого символа, `LOWER` — оставшейся части, `CONCAT` соединяет их. Проверены обе колонки во всех **599 строках**. Исходные адреса не изменились. На снимке показано начало результата. Части адресов до @ скрыты в публичных снимках.

[SQL-файл](sql/06-format-email.sql)

![Результат задания 6](img/06-format-email.png)

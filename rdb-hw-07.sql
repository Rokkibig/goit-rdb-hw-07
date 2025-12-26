USE goit_rdb_hw_03;

-- p1: year/month/day from orders.date
SELECT
  id,
  date,
  YEAR(date)  AS year,
  MONTH(date) AS month,
  DAY(date)   AS day
FROM orders;

-- p2: add 1 day
SELECT
  id,
  date,
  DATE_ADD(date, INTERVAL 1 DAY) AS date_plus_1_day
FROM orders;

-- p3: unix timestamp
SELECT
  id,
  date,
  UNIX_TIMESTAMP(date) AS unix_ts
FROM orders;

-- p4: count rows in range
SELECT
  COUNT(*) AS rows_in_range
FROM orders
WHERE date BETWEEN '1996-07-10 00:00:00' AND '1996-10-08 00:00:00';

-- p5: json object
SELECT
  id,
  date,
  JSON_OBJECT('id', id, 'date', date) AS json_obj
FROM orders;

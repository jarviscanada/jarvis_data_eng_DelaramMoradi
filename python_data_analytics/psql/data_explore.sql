-- Inspect the table schema
\d+ retail;

-- Q1: Show first 10 rows
SELECT
    *
FROM
    retail
LIMIT
    10;

-- Q2: Check # of records
SELECT
    COUNT(*)
FROM
    retail;

-- Q3: number of clients (e.g. unique client ID)
SELECT
    COUNT(DISTINCT customer_id)
FROM
    retail;


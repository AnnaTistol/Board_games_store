USE board_games_store;

SELECT
    *
FROM
    employee;

SELECT
    employee_id,
    user_name,
    first_name,
    last_name,
    position
FROM
    employee;

SELECT
    employee_id,
    user_name,
    first_name,
    last_name,
    position
FROM
    employee
LIMIT 7;

SELECT DISTINCT
    position
FROM
    employee;

SELECT DISTINCT
    position
FROM
    employee
ORDER BY
    position ASC;

SELECT DISTINCT
    position
FROM
    employee
ORDER BY
    position DESC;

SELECT
    employee_id,
    user_name,
    first_name,
    last_name,
    position,
    employment_date
FROM
    employee
WHERE
    position = 'Seller'
ORDER BY
    employment_date ASC;

SELECT
    employee_id,
    user_name,
    first_name,
    last_name,
    position,
    employment_date
FROM
    employee
WHERE
    (
        position = 'Seller'
        OR
        position = 'Consultant'
    )
    AND
    employment_date > '2018-01-01'
ORDER BY
    employment_date DESC;

SELECT
    last_name,
    first_name,
    position,
    employment_date
FROM
    employee
WHERE
    (
        position LIKE 'Seller'
        OR
        position IN ('Senior Consultant', 'Consultant')
    )
    AND
    employment_date > '2018-01-01'
ORDER BY
    employment_date DESC;

-- Рішення 2: шаблони LIKE + NOT LIKE
SELECT
    last_name,
    first_name,
    position,
    employment_date
FROM
    employee
WHERE
    (
        position LIKE 'S_____'
        OR
        (
            position LIKE '%Consultant'
            AND
            position NOT LIKE 'Assistant%'
        )
    )
    AND
    employment_date > '2018-01-01'
ORDER BY
    employment_date DESC;

SELECT
    employee_id,
    last_name,
    first_name,
    position,
    manager_id,
    store_id
FROM
    employee
WHERE
    manager_id IS NULL
    OR
    store_id IS NOT NULL
ORDER BY
    manager_id ASC;

SELECT
    last_name,
    first_name,
    position,
    employment_date,
    salary
FROM
    employee
WHERE
    employment_date BETWEEN '2016-01-01' AND '2016-12-31'
    AND
    salary BETWEEN 15000 AND 30000
ORDER BY
    last_name ASC;

SELECT
    last_name,
    first_name,
    position,
    CASE
        WHEN position = 'Senior Consultant'                  THEN 'Can Sales, Consulting and Lead game demos'
        WHEN position IN ('Senior Consultant', 'Consultant') THEN 'Can Sales and Consulting'
        WHEN position IN ('Seller', 'Cashier')               THEN 'Can only Sale'
        WHEN position LIKE '%Manager'                        THEN 'Store management'
        ELSE 'Service Roles'
    END AS 'Relation to Customer'
FROM
    employee
ORDER BY
    last_name;

SELECT
    last_name       AS `Last Name`,
    first_name      AS `First Name`,
    position        AS Title,
    employment_date AS `Hire Date`
FROM
    employee;

SELECT
    *
FROM
    customer
ORDER BY
    last_name ASC;

SELECT DISTINCT
    category
FROM
    game
ORDER BY
    category ASC;

SELECT
    game_name,
    category,
    min_players,
    play_time,
    min_age,
    price
FROM
    game
WHERE
    publisher_id = 5
ORDER BY
    game_name ASC;

SELECT
    first_name,
    last_name,
    birth_date,
    phone_number,
    email
FROM
    customer
WHERE
    birth_date BETWEEN '1990-01-01' AND '2000-12-31'
ORDER BY
    last_name ASC;

SELECT
    *
FROM
    game
WHERE
    category = 'Strategy'
    AND
    stock_amount > 0
    AND
    play_time <= 90;

SELECT
    *
FROM
    game
WHERE
    category IN ('Family', 'Party')
    AND
    stock_amount > 0
    AND
    min_age IN (7, 8)
ORDER BY
    category,
    game_name;

SELECT
    *
FROM
    invoice
WHERE
    customer_id IS NULL
ORDER BY
    invoice_datetime;

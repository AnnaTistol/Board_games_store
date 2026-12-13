/* =====================================================================
   Лабораторна робота №5. Мова SQL. Вибірка та аналіз даних
   з кількох таблиць. SQL Joins.
   База даних: board_games_store — магазин настільних ігор (MySQL 8.4)
   Аналог завдань ЛР 5 для предметної області:
   department -> store, product -> game, transaction_moment -> invoice_datetime.
   Запуск у Workbench: поставити курсор у потрібний запит
   і Cmd+Enter (один запит) або Cmd+Shift+Enter (весь скрипт).
   ===================================================================== */

USE board_games_store;

/* ---------------------------------------------------------------------
   Завдання 5.1. Список усіх керівників (MySQL Aliases).
   Псевдонім таблиці Managers, псевдоніми стовпців.
   --------------------------------------------------------------------- */
SELECT
    employee_id "Manager ID",
    last_name "Manager Last Name",
    first_name 'Manager First Name',
    position 'Manager Title',
    employment_date AS 'Manager Hire Date'
FROM
    employee AS Managers
WHERE
    position IN ('Director', 'Store Manager');

/* ---------------------------------------------------------------------
   Завдання 5.2. Усі працівники та їхні керівники (Self Join).
   Таблиця employee двічі: e — працівник, m — його керівник.
   --------------------------------------------------------------------- */
SELECT
    e.employee_id "Employee ID",
    e.last_name "Employee Last Name",
    e.first_name 'Employee First Name',
    e.position 'Employee Title',
    e.employment_date AS 'Employee Hire Date',
    e.manager_id "Employee Manager ID",
    m.employee_id "Manager ID",
    m.last_name "Manager Last Name",
    m.first_name 'Manager First Name',
    m.position 'Manager Title',
    m.employment_date AS 'Manager Hire Date'
FROM
    employee AS e,
    employee AS m
WHERE
    e.manager_id = m.employee_id;

/* ---------------------------------------------------------------------
   Завдання 5.3. Усі працівники та назви магазинів (Equijoin).
   --------------------------------------------------------------------- */
SELECT
    e.employee_id "Employee ID",
    e.last_name "Employee Last Name",
    e.first_name 'Employee First Name',
    e.position 'Employee Title',
    e.store_id "Employee Store ID",
    s.store_id "Store ID",
    s.store_name "Store name"
FROM
    employee AS e,
    store AS s
WHERE
    e.store_id = s.store_id;

/* ---------------------------------------------------------------------
   Завдання 5.4. Працівники, які здійснювали продажі (INNER JOIN).
   Варіант 1: JOIN ... ON
   --------------------------------------------------------------------- */
SELECT
    e.employee_id "Employee ID",
    e.last_name "Employee Last Name",
    e.first_name 'Employee First Name',
    e.position 'Employee Title',
    i.employee_id "Invoice Employee ID",
    i.invoice_id 'Invoice',
    i.invoice_datetime 'Transaction moment'
FROM
    employee AS e
JOIN
    invoice AS i
ON
    e.employee_id = i.employee_id
ORDER BY
    i.invoice_datetime;

/* Завдання 5.4. Варіант 2: JOIN ... USING (стовпець з однаковою назвою) */
SELECT
    e.employee_id "Employee ID",
    e.last_name "Employee Last Name",
    e.first_name 'Employee First Name',
    e.position 'Employee Title',
    i.employee_id "Invoice Employee ID",
    i.invoice_id 'Invoice',
    i.invoice_datetime 'Transaction moment'
FROM
    employee AS e
JOIN
    invoice AS i
USING (employee_id)
ORDER BY
    i.invoice_datetime;

/* ---------------------------------------------------------------------
   Завдання 5.5. Те саме через NATURAL JOIN
   (спільний стовпець employee_id знаходиться автоматично).
   --------------------------------------------------------------------- */
SELECT
    e.employee_id "Employee ID",
    e.last_name "Employee Last Name",
    e.first_name 'Employee First Name',
    e.position 'Employee Title',
    i.employee_id "Invoice Employee ID",
    i.invoice_id 'Invoice',
    i.invoice_datetime 'Transaction moment'
FROM
    employee AS e
NATURAL JOIN
    invoice AS i
ORDER BY
    i.invoice_datetime;

/* ---------------------------------------------------------------------
   Завдання 5.6. Продажі: працівник + інвойс + клієнт (JOIN 3 таблиць).
   --------------------------------------------------------------------- */
SELECT
    e.employee_id "Employee ID",
    e.last_name "Employee Last Name",
    e.first_name 'Employee First Name',
    e.position 'Employee Title',
    i.employee_id "Invoice Employee ID",
    i.invoice_id 'Invoice',
    i.customer_id 'Invoice Customer ID',
    i.invoice_datetime 'Transaction moment',
    c.customer_id 'Customer ID',
    c.last_name 'Customer Last Name',
    c.first_name 'Customer First Name'
FROM
    employee AS e
NATURAL JOIN
    invoice AS i
JOIN
    customer AS c
USING (customer_id)
ORDER BY
    i.invoice_datetime;

/* ---------------------------------------------------------------------
   Завдання 5.7. Продажі неавторизованим клієнтам (LEFT JOIN).
   LEFT JOIN залишає інвойси без клієнта, WHERE ... IS NULL відбирає їх.
   --------------------------------------------------------------------- */
SELECT
    e.employee_id "Employee ID",
    e.last_name "Employee Last Name",
    e.first_name 'Employee First Name',
    e.position 'Employee Title',
    i.invoice_id 'Invoice',
    i.customer_id 'Invoice Customer ID',
    i.invoice_datetime 'Transaction moment',
    c.customer_id 'Customer ID',
    c.last_name 'Customer Last Name',
    c.first_name 'Customer First Name'
FROM
    employee AS e
NATURAL JOIN
    invoice AS i
LEFT JOIN
    customer AS c
USING (customer_id)
WHERE
    customer_id IS NULL
ORDER BY
    i.invoice_datetime;

/* ---------------------------------------------------------------------
   Завдання 5.8. Організаційна структура мережі (RIGHT + LEFT JOIN).
   RIGHT JOIN — усі працівники, навіть без магазину (бухгалтер, склад);
   LEFT JOIN — керівник працівника (для директора буде NULL).
   --------------------------------------------------------------------- */
SELECT
-- Employee as e
    e.employee_id 'Employee id',
    e.last_name 'Employee Last Name',
    e.first_name 'Employee First Name',
    e.position 'Employee position',
    e.manager_id 'Employee Manager Id',
    e.store_id 'Employee store_id',
-- Manager as m
    m.employee_id 'Manager ID',
    m.last_name 'Manager Last Name',
    m.first_name 'Manager First Name',
    m.position 'Manager position',
    m.store_id 'Manager Store Id',
-- store
    s.store_id 'Store ID',
    s.store_name 'Store Name',
    s.city 'Store City'
FROM
    store AS s
RIGHT JOIN
    employee AS e
ON
    e.store_id = s.store_id
LEFT JOIN
    employee AS m
ON
    e.manager_id = m.employee_id;

/* ---------------------------------------------------------------------
   Завдання 5.9. Хто може / не може консультувати (UNION).
   --------------------------------------------------------------------- */
SELECT
    employee_id,
    first_name,
    last_name,
    position,
    'Consulting' AS Responsibility
FROM
    employee
WHERE
    position LIKE '%Consultant%'
UNION
SELECT
    employee_id,
    first_name,
    last_name,
    position,
    'Not Consulting'
FROM
    employee
WHERE
    position NOT LIKE '%Consultant%'
ORDER BY
    last_name;


/* =====================================================================
   ДОМАШНЄ ЗАВДАННЯ
   ===================================================================== */

/* ДЗ 1. Усі замовлені ігри з іменами клієнтів і моментом транзакції,
   відсортовані за Orders ID. Різні методи запитів з кількох таблиць.
   Примітка: LEFT JOIN customer, щоб не втратити замовлення
   неавторизованих клієнтів (customer_id = NULL). */

/* ДЗ 1. Спосіб 1: JOIN ... ON */
SELECT
    o.orders_id AS 'Orders ID',
    g.game_name AS 'Game name',
    g.category AS 'Game category',
    i.invoice_id AS 'Invoice ID',
    i.invoice_datetime AS 'Transaction moment',
    c.last_name AS 'Customer last name',
    c.first_name AS 'Customer first name'
FROM
    orders AS o
JOIN
    game AS g
ON
    o.game_id = g.game_id
JOIN
    invoice AS i
ON
    o.invoice_id = i.invoice_id
LEFT JOIN
    customer AS c
ON
    i.customer_id = c.customer_id
ORDER BY
    o.orders_id;

/* ДЗ 1. Спосіб 2: JOIN ... USING */
SELECT
    o.orders_id AS 'Orders ID',
    g.game_name AS 'Game name',
    g.category AS 'Game category',
    i.invoice_id AS 'Invoice ID',
    i.invoice_datetime AS 'Transaction moment',
    c.last_name AS 'Customer last name',
    c.first_name AS 'Customer first name'
FROM
    orders AS o
JOIN
    game AS g
USING (game_id)
JOIN
    invoice AS i
USING (invoice_id)
LEFT JOIN
    customer AS c
USING (customer_id)
ORDER BY
    o.orders_id;

/* ДЗ 1. Спосіб 3: Equijoin (таблиці через кому, умова у WHERE).
   Так виходять лише замовлення авторизованих клієнтів
   (рядки з customer_id = NULL не мають пари). */
SELECT
    o.orders_id AS 'Orders ID',
    g.game_name AS 'Game name',
    g.category AS 'Game category',
    i.invoice_id AS 'Invoice ID',
    i.invoice_datetime AS 'Transaction moment',
    c.last_name AS 'Customer last name',
    c.first_name AS 'Customer first name'
FROM
    orders AS o,
    game AS g,
    invoice AS i,
    customer AS c
WHERE
    o.game_id = g.game_id
    AND
    o.invoice_id = i.invoice_id
    AND
    i.customer_id = c.customer_id
ORDER BY
    o.orders_id;

/* ДЗ 2. Співробітники магазину Meeple Kyiv і всі ігри,
   які вони продали з 2025-07-01 по 2025-10-01 включно, сортування за Orders ID. */
SELECT
    o.orders_id AS 'Orders ID',
    e.last_name AS 'Employee last name',
    e.first_name AS 'Employee first name',
    s.store_name AS 'Store',
    g.game_name AS 'Game name',
    g.category AS 'Game category',
    i.invoice_id AS 'Invoice ID',
    i.invoice_datetime AS 'Transaction moment',
    c.last_name AS 'Customer last name',
    c.first_name AS 'Customer first name'
FROM
    orders AS o
JOIN
    game AS g
ON
    o.game_id = g.game_id
JOIN
    invoice AS i
ON
    o.invoice_id = i.invoice_id
JOIN
    employee AS e
ON
    i.employee_id = e.employee_id
JOIN
    store AS s
ON
    e.store_id = s.store_id
LEFT JOIN
    customer AS c
ON
    i.customer_id = c.customer_id
WHERE
    s.store_name = 'Meeple Kyiv'
    AND
    i.invoice_datetime >= '2025-07-01'
    AND
    i.invoice_datetime < '2025-10-02'   -- включно з усім днем 2025-10-01
ORDER BY
    o.orders_id;

/* ДЗ 3. Усі клієнти, клієнти без замовлень і замовлення без клієнтів.
   У MySQL немає FULL OUTER JOIN, тому LEFT JOIN UNION RIGHT JOIN.
   Сортування за ID інвойсу (рядки без інвойсу — NULL — ідуть першими). */
SELECT
    c.customer_id AS 'Customer ID',
    c.last_name AS 'Last Name',
    c.first_name AS 'First Name',
    i.invoice_id AS 'Invoice ID',
    i.invoice_datetime AS 'Transaction Moment'
FROM
    customer AS c
LEFT JOIN
    invoice AS i
ON
    c.customer_id = i.customer_id
UNION
SELECT
    c.customer_id,
    c.last_name,
    c.first_name,
    i.invoice_id,
    i.invoice_datetime
FROM
    customer AS c
RIGHT JOIN
    invoice AS i
ON
    c.customer_id = i.customer_id
ORDER BY
    `Invoice ID`;

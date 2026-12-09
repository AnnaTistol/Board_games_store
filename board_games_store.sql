DROP DATABASE IF EXISTS board_games_store;
CREATE DATABASE board_games_store;
USE board_games_store;

CREATE TABLE store (
  store_id     INT NOT NULL,
  store_name   VARCHAR(30) NOT NULL,
  city         VARCHAR(30) NOT NULL,
  street       VARCHAR(40) NOT NULL,
  building_no  INT NOT NULL,
  phone_number INT,
  PRIMARY KEY (store_id)
);

CREATE TABLE employee (
  employee_id     INT NOT NULL,
  user_name       VARCHAR(30) NOT NULL,
  first_name      VARCHAR(30) NOT NULL,
  last_name       VARCHAR(30) NOT NULL,
  position        VARCHAR(15) NOT NULL,
  store_id        INT,
  employment_date DATE NOT NULL,
  manager_id      INT,
  salary          FLOAT,
  PRIMARY KEY (employee_id)
);

CREATE TABLE customer (
  customer_id  INT NOT NULL AUTO_INCREMENT,
  first_name   VARCHAR(30) NOT NULL,
  last_name    VARCHAR(30) NOT NULL,
  birth_date   DATE NOT NULL,
  phone_number INT NOT NULL,
  email        VARCHAR(50) NOT NULL,
  discount     INT NOT NULL,
  PRIMARY KEY (customer_id)
);

CREATE TABLE publisher (
  publisher_id   INT NOT NULL,
  publisher_name VARCHAR(30) NOT NULL,
  country        VARCHAR(30) NOT NULL,
  website        VARCHAR(100) NOT NULL,
  phone_number   INT NOT NULL,
  PRIMARY KEY (publisher_id)
);

CREATE TABLE game (
  game_id          INT NOT NULL,
  game_name        VARCHAR(40) NOT NULL,
  game_description VARCHAR(150) NOT NULL,
  category         VARCHAR(30) NOT NULL,
  min_players      INT NOT NULL,
  play_time        TIME NOT NULL,
  stock_amount     INT NOT NULL,
  publisher_id     INT NOT NULL,
  price            FLOAT NOT NULL,
  min_age          INT NOT NULL,
  PRIMARY KEY (game_id)
);

CREATE TABLE orders (
  orders_id          INT NOT NULL AUTO_INCREMENT,
  employee_id        INT NOT NULL,
  customer_id        INT NOT NULL,
  game_id            INT NOT NULL,
  amount             INT NOT NULL,
  transaction_type   INT NOT NULL,
  transaction_moment DATETIME NOT NULL,
  PRIMARY KEY (orders_id)
);

ALTER TABLE employee  ADD CONSTRAINT employee_fk0  FOREIGN KEY (store_id)     REFERENCES store(store_id);
ALTER TABLE employee  ADD CONSTRAINT employee_fk1  FOREIGN KEY (manager_id)   REFERENCES employee(employee_id);
ALTER TABLE orders    ADD CONSTRAINT orders_fk0    FOREIGN KEY (employee_id)  REFERENCES employee(employee_id);
ALTER TABLE orders    ADD CONSTRAINT orders_fk1    FOREIGN KEY (customer_id)  REFERENCES customer(customer_id);
ALTER TABLE orders    ADD CONSTRAINT orders_fk2    FOREIGN KEY (game_id)      REFERENCES game(game_id);
ALTER TABLE game      ADD CONSTRAINT game_fk0      FOREIGN KEY (publisher_id) REFERENCES publisher(publisher_id);


/* 
   Бізнес-потреба: один продаж (чек) оформлює один працівник,
   і в ньому може бути одна або більше ігор.
   Купувати можуть і незареєстровані клієнти -> customer_id NULL.
*/

CREATE TABLE IF NOT EXISTS invoice (
  invoice_id       BIGINT NOT NULL,
  employee_id      INT NOT NULL,
  customer_id      INT,
  payment_method   INT NOT NULL,
  invoice_datetime DATETIME NOT NULL,
  status           VARCHAR(10) NOT NULL
);

ALTER TABLE orders ADD invoice_id BIGINT NOT NULL;
ALTER TABLE orders ADD order_datetime DATETIME NOT NULL;
ALTER TABLE orders ADD quantity INT NOT NULL;

ALTER TABLE orders DROP COLUMN transaction_type;
ALTER TABLE orders DROP COLUMN transaction_moment;
ALTER TABLE orders DROP COLUMN amount;

ALTER TABLE orders DROP FOREIGN KEY orders_fk0;
ALTER TABLE orders DROP FOREIGN KEY orders_fk1;
ALTER TABLE orders DROP COLUMN employee_id;
ALTER TABLE orders DROP COLUMN customer_id;

ALTER TABLE customer  MODIFY COLUMN phone_number BIGINT NOT NULL;
ALTER TABLE store     MODIFY COLUMN phone_number BIGINT;
ALTER TABLE publisher MODIFY COLUMN phone_number BIGINT NOT NULL;

ALTER TABLE employee  MODIFY COLUMN position VARCHAR(30) NOT NULL;

ALTER TABLE employee  MODIFY COLUMN salary DECIMAL(10,2) NOT NULL;
ALTER TABLE game      MODIFY COLUMN price  DECIMAL(10,2) NOT NULL;

ALTER TABLE game      MODIFY COLUMN play_time INT NOT NULL;

ALTER TABLE store     MODIFY COLUMN building_no INT;
ALTER TABLE publisher MODIFY COLUMN website VARCHAR(100);

ALTER TABLE invoice ADD PRIMARY KEY (invoice_id);

ALTER TABLE orders  ADD CONSTRAINT orders_fk3  FOREIGN KEY (invoice_id)  REFERENCES invoice(invoice_id);
ALTER TABLE invoice ADD CONSTRAINT invoice_fk0 FOREIGN KEY (employee_id) REFERENCES employee(employee_id);
ALTER TABLE invoice ADD CONSTRAINT invoice_fk1 FOREIGN KEY (customer_id) REFERENCES customer(customer_id);

ALTER TABLE employee  ADD CONSTRAINT uq_employee_user_name   UNIQUE (user_name);
ALTER TABLE customer  ADD CONSTRAINT uq_customer_email       UNIQUE (email);
ALTER TABLE customer  ADD CONSTRAINT uq_customer_phone       UNIQUE (phone_number);
ALTER TABLE publisher ADD CONSTRAINT uq_publisher_name       UNIQUE (publisher_name);

ALTER TABLE store     ALTER city         SET DEFAULT 'Lviv';
ALTER TABLE customer  ALTER discount     SET DEFAULT 0;
ALTER TABLE game      ALTER stock_amount SET DEFAULT 0;       -- нова гра ще не на складі
ALTER TABLE invoice   ALTER status       SET DEFAULT 'paid';

SHOW TABLES;


create schema project;
set search_path to project;

CREATE TABLE customers ( customer_id  INTEGER PRIMARY KEY,
full_name    VARCHAR(100),
gender       VARCHAR(10),
county       VARCHAR(50), 
signup_date  DATE );

CREATE TABLE orders ( 
order_id        INTEGER PRIMARY KEY, 
customer_id     INTEGER references customers(customer_id), 
order_date      DATE,
product         VARCHAR(100),
category        VARCHAR(50),
amount          NUMERIC(12,2), 
payment_method  VARCHAR(30), 
status          VARCHAR(20) );
-- \copy customers FROM 'data/customers.csv' WITH (FORMAT csv, HEADER true);
-- \copy orders FROM 'data/orders.csv' WITH (FORMAT csv, HEADER true);

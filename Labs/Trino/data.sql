-- Creation of the lab schema
CREATE SCHEMA trino_postgres.lab;

-- Creation of the table orders
CREATE OR REPLACE TABLE lab.orders(
	order_id INTEGER,
	order_date DATE,
	customer_id INTEGER,
	status VARCHAR,
	amount DECIMAL(10,2)
);

-- Let's insert some values in the table orders
INSERT INTO lab.orders VALUES
(1,CAST('2023-01-15' AS DATE),101,'completed',CAST(50.00 AS DECIMAL(10,2))),
(2,CAST('2023-01-16' AS DATE),102,'completed',CAST(125.50 AS DECIMAL(10,2))),
(3,CAST('2023-01-18' AS DATE),101,'returned',CAST(50.00 AS DECIMAL(10,2))),
(4,CAST('2023-02-02' AS DATE),103,'completed',CAST(200.00 AS DECIMAL(10,2)))
;
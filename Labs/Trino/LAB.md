# Hands-On Lab: Getting Started with Trino

This minimal lab will walk you through setting up a Trino cluster and a SQL database, loading raw data, and playing with the data. We will use **DuckDB** as the database because it runs locally and requires zero setup.

## Prerequisites

*   Docker engine installed
*   Docker compose installed

---

## Step 1: Deploy Trino and Postgres containers

First we will 

1. deploy Trino and Postgres containers:
   ```bash
   docker compose up -d
   ```

2. Verify everything is running correctly:
   ```bash
   docker container ls
   ```

---

## Step 2: Setting Up

Now we will insert some data.

1. Run the following command to get into the Trino container:
   ```bash
   docker exec -it trino-engine /bin/bash
   ```

2. Run the `trino` command to use Trino CLI to interact with Trino server (you can also use a client like DBeaver):

3. Create a new schema in the catalog `trino_postgres`:
   ```sql
   CREATE SCHEMA trino_postgres.lab;
   ```

4. Create a new table in the schema `trino_postgres.lab`:
   ```sql
   CREATE TABLE lab.orders(
	order_id INTEGER,
	order_date DATE,
	customer_id INTEGER,
	status VARCHAR,
	amount DECIMAL(10,2)
   );
   ```

5. Insert some data into the table:
   ```sql
   INSERT INTO lab.orders VALUES
    (1,CAST('2023-01-15' AS DATE),101,'completed',CAST(50.00 AS DECIMAL(10,2))),
    (2,CAST('2023-01-16' AS DATE),102,'completed',CAST(125.50 AS DECIMAL(10,2))),
    (3,CAST('2023-01-18' AS DATE),101,'returned',CAST(50.00 AS DECIMAL(10,2))),
    (4,CAST('2023-02-02' AS DATE),103,'completed',CAST(200.00 AS DECIMAL(10,2)))
    ;
   ```

---

## Step 3: Playing with Data

Feel free to explore, transform or whatever with the loaded data.

Example:
```sql
-- Count orders and total revenue by status
SELECT status,
       COUNT(*) AS count_order,
       SUM(amount) AS total_revenue 
FROM lab.orders
GROUP BY status
ORDER BY count_order DESC;
```

---

## Step 4: Explore the UI

Trino has a web UI that you can use to monitor the cluster (the coordinator and the worker(s)). Copy-paste the following URL into your browser:
```javascript
http://localhost:8081
```

## Conclusion

Congratulations! You have successfully:
1. Set up a Trino cluster and a local database.
2. Loaded raw data to the database.
3. Queried the data through Trino.
4. Explored the Trino UI.
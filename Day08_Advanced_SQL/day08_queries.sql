ALTER TABLE products
ADD COLUMN category VARCHAR(50);

UPDATE products
SET category = CASE
    WHEN product_id IN (101, 106, 107) THEN 'Computers'
    WHEN product_id IN (102, 108) THEN 'Devices'
    WHEN product_id IN (103, 104, 105) THEN 'Accessories'
END;

ALTER TABLE orders
ADD COLUMN order_date DATE;

UPDATE orders
SET order_date = CASE
    WHEN order_id IN (1001, 1002) THEN DATE '2026-01-15'
    WHEN order_id IN (1003, 1004) THEN DATE '2026-01-20'
    WHEN order_id IN (1005, 1006) THEN DATE '2026-02-10'
    WHEN order_id IN (1007, 1008) THEN DATE '2026-02-20'
    WHEN order_id IN (1009, 1010) THEN DATE '2026-03-15'
END;

SELECT order_id, order_date
FROM orders
ORDER BY order_id;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    salary DECIMAL(10,2)
);

INSERT INTO employees VALUES
(1, 'Rahul', 30000),
(2, 'Amit', 45000),
(3, 'Priya', 50000),
(4, 'Sneha', 35000),
(5, 'Rohan', 60000),
(6, 'Neha', 45000);

SELECT customers.name, orders.order_id, orders.amount
FROM customers
INNER JOIN orders
ON customers.customer_id = orders.customer_id;

SELECT customers.name, orders.order_id
FROM customers
LEFT JOIN orders
ON customers.customer_id = orders.customer_id;

SELECT customers.name, products.product_name
FROM customers
INNER JOIN orders
ON customers.customer_id = orders.customer_id
INNER JOIN products
ON orders.product_id = products.product_id;

SELECT name
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM orders
    GROUP BY customer_id
    HAVING SUM(amount) > 10000
);

SELECT *
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
);


WITH customer_sales AS (
    SELECT customer_id, SUM(amount) AS total_spent
    FROM orders
    GROUP BY customer_id
)
SELECT customers.name, customer_sales.total_spent
FROM customer_sales
JOIN customers
ON customer_sales.customer_id = customers.customer_id
ORDER BY total_spent DESC
LIMIT 3;

WITH product_ranking AS (
    SELECT product_name, category, price,
    ROW_NUMBER() OVER (
        PARTITION BY category
        ORDER BY price DESC
    ) AS row_num
    FROM products
)
SELECT *
FROM product_ranking
WHERE row_num <= 3;

SELECT customer_id, SUM(amount) AS total_sales,
RANK() OVER (ORDER BY SUM(amount) DESC) AS ranking
FROM orders
GROUP BY customer_id;

SELECT product_name, price,
DENSE_RANK() OVER (ORDER BY price DESC) AS ranking
FROM products;

SELECT customer_id, order_id, amount,
ROW_NUMBER() OVER (
    PARTITION BY customer_id
    ORDER BY order_date
) AS row_num
FROM orders;

SELECT customer_id, order_id, amount,
ROW_NUMBER() OVER (
    PARTITION BY customer_id
    ORDER BY order_date
) AS row_num
FROM orders;

SELECT
DATE_TRUNC('month', order_date) AS month,
SUM(amount) AS monthly_revenue
FROM orders
GROUP BY DATE_TRUNC('month', order_date)
ORDER BY month;

WITH monthly_sales AS (
    SELECT
    DATE_TRUNC('month', order_date) AS month,
    SUM(amount) AS revenue
    FROM orders
    GROUP BY DATE_TRUNC('month', order_date)
)
SELECT month, revenue,
LAG(revenue) OVER (ORDER BY month) AS previous_revenue
FROM monthly_sales;

WITH monthly_sales AS (
    SELECT
    DATE_TRUNC('month', order_date) AS month,
    SUM(amount) AS revenue
    FROM orders
    GROUP BY DATE_TRUNC('month', order_date)
),
sales_growth AS (
    SELECT month, revenue,
    LAG(revenue) OVER (ORDER BY month) AS previous_revenue
    FROM monthly_sales
)
SELECT month, revenue, previous_revenue,
ROUND(
    ((revenue - previous_revenue) / NULLIF(previous_revenue, 0)) * 100,
    2
) AS growth_percentage
FROM sales_growth;

WITH monthly_sales AS (
    SELECT
    DATE_TRUNC('month', order_date) AS month,
    SUM(amount) AS revenue
    FROM orders
    GROUP BY DATE_TRUNC('month', order_date)
)
SELECT month, revenue,
LEAD(revenue) OVER (ORDER BY month) AS next_month_revenue
FROM monthly_sales;

SELECT customers.name
FROM customers
LEFT JOIN orders
ON customers.customer_id = orders.customer_id
WHERE orders.order_id IS NULL;

WITH latest_orders AS (
    SELECT *,
    ROW_NUMBER() OVER (
        PARTITION BY customer_id
        ORDER BY order_date DESC
    ) AS rn
    FROM orders
)
SELECT *
FROM latest_orders
WHERE rn = 1;

SELECT order_date, order_id, amount,
SUM(amount) OVER (
    ORDER BY order_date, order_id
) AS running_total
FROM orders;

SELECT customer_id, order_id, amount,
AVG(amount) OVER (
    PARTITION BY customer_id
) AS average_amount
FROM orders;

SELECT employee_name, salary,
RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM employees;

SELECT *
FROM (
    SELECT employee_name, salary,
    DENSE_RANK() OVER (
        ORDER BY salary DESC
    ) AS ranking
    FROM employees
) AS ranked_employees
WHERE ranking = 2;
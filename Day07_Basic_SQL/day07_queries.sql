CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50),
    email VARCHAR(100)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    product_id INT REFERENCES products(product_id),
    amount DECIMAL(10,2)
);

INSERT INTO customers (customer_id, name, city, email)
VALUES
(1, 'Rahul', 'Pune', 'rahul@gmail.com'),
(2, 'Amit', 'Mumbai', 'amit@gmail.com'),
(3, 'Priya', 'Pune', 'priya@gmail.com'),
(4, 'Sneha', 'Delhi', 'sneha@gmail.com'),
(5, 'Rohan', 'Nashik', 'rohan@gmail.com'),
(6, 'Neha', 'Mumbai', 'neha@gmail.com'),
(7, 'Karan', 'Pune', 'karan@gmail.com'),
(8, 'Pooja', 'Delhi', 'pooja@gmail.com');

INSERT INTO products (product_id, product_name, price)
VALUES
(101, 'Laptop', 55000),
(102, 'Mobile', 25000),
(103, 'Headphones', 1500),
(104, 'Keyboard', 800),
(105, 'Mouse', 500),
(106, 'Monitor', 12000),
(107, 'Tablet', 18000),
(108, 'Smartwatch', 5000);


INSERT INTO orders (order_id, customer_id, product_id, amount)
VALUES
(1001, 1, 101, 55000),
(1002, 2, 102, 25000),
(1003, 3, 103, 1500),
(1004, 4, 104, 800),
(1005, 5, 105, 500),
(1006, 6, 106, 12000),
(1007, 7, 107, 18000),
(1008, 8, 108, 5000),
(1009, 1, 103, 1500),
(1010, 2, 106, 12000);


SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;

SELECT * FROM customers;

SELECT * FROM customers
WHERE city = 'Pune';

SELECT * FROM orders
WHERE amount > 5000;

SELECT * FROM products;

SELECT * FROM products
WHERE price > 1000;

SELECT * FROM customers
ORDER BY name ASC;

SELECT * FROM products
ORDER BY price DESC
LIMIT 1;

SELECT COUNT(*) FROM customers;

SELECT SUM(amount) FROM orders;

SELECT AVG(amount) FROM orders;

SELECT MIN(amount) FROM orders;

SELECT MAX(amount) FROM orders;

SELECT DISTINCT city FROM customers;

SELECT city, COUNT(*)
FROM customers
GROUP BY city;

SELECT city, COUNT(*)
FROM customers
GROUP BY city
HAVING COUNT(*) > 5;

SELECT customer_id, SUM(amount)
FROM orders
GROUP BY customer_id;

SELECT * FROM products
WHERE price BETWEEN 500 AND 5000;

SELECT customers.name, orders.amount
FROM customers
JOIN orders
ON customers.customer_id = orders.customer_id;

SELECT product_name, price,
CASE
    WHEN price > 5000 THEN 'Expensive'
    WHEN price > 1000 THEN 'Medium'
    ELSE 'Affordable'
END AS category
FROM products;

SELECT * FROM orders
ORDER BY amount DESC
LIMIT 5;
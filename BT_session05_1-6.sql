CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(255),
    price DECIMAL(10,2),
    stock INT,
    sold_quantity INT,
    status ENUM('active', 'inactive')
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    full_name VARCHAR(255),
    email VARCHAR(255),
    city VARCHAR(255),
    status ENUM('active', 'inactive')
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    total_amount DECIMAL(10,2),
    order_date DATE,
    status ENUM('pending', 'completed', 'cancelled')
);

INSERT INTO products (product_id, product_name, price, stock, sold_quantity, status) VALUES
(1, 'Laptop', 15000000, 10, 120, 'active'),
(2, 'Mouse', 250000, 100, 300, 'active'),
(3, 'Keyboard', 500000, 50, 180, 'active'),
(4, 'Monitor', 3000000, 20, 90, 'active'),
(5, 'Printer', 2000000, 0, 40, 'inactive'),
(6, 'USB Cable', 100000, 200, 500, 'active'),
(7, 'Headphone', 1200000, 30, 150, 'active'),
(8, 'Webcam', 900000, 25, 70, 'inactive'),
(9, 'SSD 1TB', 2500000, 15, 110, 'active'),
(10, 'RAM 16GB', 1800000, 40, 130, 'active'),
(11, 'Router', 1300000, 35, 95, 'active'),
(12, 'Speaker', 2800000, 18, 85, 'active'),
(13, 'Tablet', 3200000, 12, 60, 'active'),
(14, 'Smartphone', 7000000, 22, 140, 'active'),
(15, 'Power Bank', 450000, 60, 210, 'active');

INSERT INTO customers (customer_id, full_name, email, city, status) VALUES
(1, 'Nguyễn Văn An', 'an.nguyen@gmail.com', 'TP.HCM', 'active'),
(2, 'Trần Thị Bình', 'binh.tran@gmail.com', 'Hà Nội', 'active'),
(3, 'Lê Hoàng Cường', 'cuong.le@gmail.com', 'Đà Nẵng', 'inactive'),
(4, 'Phạm Minh Đức', 'duc.pham@gmail.com', 'TP.HCM', 'active'),
(5, 'Võ Thị Hạnh', 'hanh.vo@gmail.com', 'Hà Nội', 'inactive');

INSERT INTO orders (order_id, customer_id, total_amount, order_date, status) VALUES
(1, 1, 3200000, '2024-05-01', 'completed'),
(2, 2, 7500000, '2024-05-03', 'completed'),
(3, 3, 1500000, '2024-05-05', 'pending'),
(4, 1, 9200000, '2024-05-06', 'completed'),
(5, 4, 4800000, '2024-05-07', 'cancelled'),
(6, 5, 6100000, '2024-05-08', 'completed'),
(7, 2, 2700000, '2024-05-09', 'pending'),
(8, 1, 8300000, '2024-05-10', 'completed'),
(9, 4, 2200000, '2024-05-11', 'pending'),
(10, 5, 5100000, '2024-05-12', 'completed'),
(11, 2, 1900000, '2024-05-13', 'completed'),
(12, 3, 6700000, '2024-05-14', 'cancelled'),
(13, 1, 4300000, '2024-05-15', 'pending'),
(14, 4, 9900000, '2024-05-16', 'completed'),
(15, 2, 3500000, '2024-05-17', 'completed');

SELECT *
FROM products;

SELECT *
FROM products
WHERE status = 'active';

SELECT *
FROM products
WHERE price > 1000000;

SELECT *
FROM products
WHERE status = 'active'
ORDER BY price ASC;

SELECT *
FROM customers;

SELECT *
FROM customers
WHERE city = 'TP.HCM';

SELECT *
FROM customers
WHERE status = 'active'
  AND city = 'Hà Nội';

SELECT *
FROM customers
ORDER BY full_name ASC;

SELECT *
FROM orders
WHERE status = 'completed';

SELECT *
FROM orders
WHERE total_amount > 5000000;

SELECT *
FROM orders
ORDER BY order_date DESC
LIMIT 5;

SELECT *
FROM orders
WHERE status = 'completed'
ORDER BY total_amount DESC;

SELECT *
FROM products
ORDER BY sold_quantity DESC
LIMIT 10;

SELECT *
FROM products
ORDER BY sold_quantity DESC
LIMIT 5 OFFSET 10;

SELECT *
FROM products
WHERE price < 2000000
ORDER BY sold_quantity DESC;

SELECT *
FROM orders
WHERE status <> 'cancelled'
ORDER BY order_date DESC
LIMIT 5 OFFSET 0;

SELECT *
FROM orders
WHERE status <> 'cancelled'
ORDER BY order_date DESC
LIMIT 5 OFFSET 5;

SELECT *
FROM orders
WHERE status <> 'cancelled'
ORDER BY order_date DESC
LIMIT 5 OFFSET 10;

SELECT *
FROM products
WHERE status = 'active'
  AND price BETWEEN 1000000 AND 3000000
ORDER BY price ASC
LIMIT 10 OFFSET 0;

SELECT *
FROM products
WHERE status = 'active'
  AND price BETWEEN 1000000 AND 3000000
ORDER BY price ASC
LIMIT 10 OFFSET 10;

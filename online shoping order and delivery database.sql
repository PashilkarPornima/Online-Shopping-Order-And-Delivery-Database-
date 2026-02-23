CREATE DATABASE OnlineShopping;
USE OnlineShopping;
-- =========================
-- CUSTOMER TABLE
-- =========================
CREATE TABLE Customer (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    contact_no VARCHAR(15) NOT NULL UNIQUE,
    address TEXT NOT NULL
);

-- =========================
-- PRODUCT TABLE
-- =========================
CREATE TABLE Product (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock_quantity INT NOT NULL
);

-- =========================
-- ORDERS TABLE
-- =========================
CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);

-- =========================
-- PAYMENT TABLE
-- =========================
CREATE TABLE Payment (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL UNIQUE,
    payment_method VARCHAR(30) NOT NULL,
    payment_status VARCHAR(20) DEFAULT 'Pending',
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

-- =========================
-- DELIVERY TABLE
-- =========================
CREATE TABLE Delivery (
    delivery_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL UNIQUE,
    delivery_address TEXT NOT NULL,
    delivery_status VARCHAR(20) DEFAULT 'Processing',
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

-- =========================
-- INSERT CUSTOMERS
-- =========================
INSERT INTO Customer (customer_name, email, contact_no, address) VALUES
('Amit Patil','amit@gmail.com','9000000001','Panvel'),
('Sneha Joshi','sneha@gmail.com','9000000002','Kharghar'),
('Rahul Mehta','rahul@gmail.com','9000000003','Kamothe'),
('Pooja Sharma','pooja@gmail.com','9000000004','Kalamboli'),
('Vikas Naik','vikas@gmail.com','9000000005','New Panvel');

-- =========================
-- INSERT PRODUCTS
-- =========================
INSERT INTO Product (product_name, price, stock_quantity) VALUES
('Laptop',55000,10),
('Smartphone',25000,20),
('Headphones',2000,50),
('Smart Watch',5000,30),
('Keyboard',1500,40);

-- =========================
-- INSERT ORDERS
-- =========================
INSERT INTO Orders (customer_id, total_amount) VALUES
(1,55000),
(2,25000),
(3,7000),
(4,5000),
(5,1500);

-- =========================
-- INSERT PAYMENTS
-- =========================
INSERT INTO Payment (order_id, payment_method, payment_status) VALUES
(1,'Credit Card','Completed'),
(2,'UPI','Completed'),
(3,'Debit Card','Pending'),
(4,'Cash on Delivery','Pending'),
(5,'UPI','Completed');

-- =========================
-- INSERT DELIVERY DETAILS
-- =========================
INSERT INTO Delivery (order_id, delivery_address, delivery_status) VALUES
(1,'Panvel','Delivered'),
(2,'Kharghar','Shipped'),
(3,'Kamothe','Processing'),
(4,'Kalamboli','Shipped'),
(5,'New Panvel','Delivered');

-- =========================
-- JOIN QUERY (FULL ORDER DETAILS)
-- =========================
SELECT 
c.customer_name,
o.order_id,
p.payment_status,
d.delivery_status
FROM Customer c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Payment p ON o.order_id = p.order_id
JOIN Delivery d ON o.order_id = d.order_id;

-- =========================
-- GROUP BY QUERY (PAYMENT STATUS COUNT)
-- =========================
SELECT payment_status, COUNT(*) AS Total_Payments
FROM Payment
GROUP BY payment_status;

-- =========================
-- SUBQUERY (CUSTOMERS WHO PLACED ORDERS)
-- =========================
SELECT customer_name
FROM Customer
WHERE customer_id IN (SELECT customer_id FROM Orders);

-- =========================
-- VIEW CREATION
-- =========================
CREATE VIEW Order_Summary AS
SELECT 
c.customer_name,
o.order_id,
d.delivery_status
FROM Customer c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Delivery d ON o.order_id = d.order_id;

-- =========================
-- TRANSACTION EXAMPLE
-- =========================
START TRANSACTION;

INSERT INTO Orders (customer_id, total_amount)
VALUES (1,3000);

INSERT INTO Payment (order_id, payment_method, payment_status)
VALUES (LAST_INSERT_ID(),'UPI','Completed');

INSERT INTO Delivery (order_id, delivery_address, delivery_status)
VALUES (LAST_INSERT_ID(),'Panvel','Processing');

COMMIT;
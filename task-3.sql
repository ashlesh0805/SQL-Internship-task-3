-- Task 3: Writing Basic SELECT Queries


DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Customers;
DROP TABLE IF EXISTS Products;

-- Create Tables

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR2(50),
    price NUMBER(10,2),
    stock INT
);

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR2(100),
    email VARCHAR2(100),
    city VARCHAR2(50)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    order_date DATE,
    quantity INT,
    status VARCHAR2(20),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- Insert Data

-- Products (Amazon / Flipkart tech products)
INSERT INTO Products VALUES (101, 'iPhone 15 Pro', 'Electronics', 135000.00, 20);
INSERT INTO Products VALUES (102, 'Samsung Galaxy S24', 'Electronics', 95000.00, 15);
INSERT INTO Products VALUES (103, 'Sony WH-1000XM5 Headphones', 'Electronics', 30000.00, 25);
INSERT INTO Products VALUES (104, 'Apple MacBook Air M2', 'Electronics', 120000.00, 10);
INSERT INTO Products VALUES (105, 'Boat Airdopes 161', 'Accessories', 1500.00, 100);
INSERT INTO Products VALUES (106, 'Dell Inspiron Laptop', 'Electronics', 65000.00, 8);
INSERT INTO Products VALUES (107, 'Kindle Paperwhite', 'Electronics', 14000.00, 12);
INSERT INTO Products VALUES (108, 'Logitech MX Master 3 Mouse', 'Accessories', 7500.00, 30);

-- Customers
INSERT INTO Customers VALUES (1, 'Ashlesh', 'gurramashlesh@gmail.com', 'Hyderabad');
INSERT INTO Customers VALUES (2, 'Sony', 'sonyappinedi@gmail.com', 'Hyderabad');
INSERT INTO Customers VALUES (3, 'Gagana', 'gagana@gmail.com', 'Warangal');
INSERT INTO Customers VALUES (4, 'Hasvitha', 'hasvitha@gmail.com', 'Karimnagar');
INSERT INTO Customers VALUES (5, 'Rohit', 'rohit@gmail.com', 'Bangalore');
INSERT INTO Customers VALUES (6, 'Priya', 'priya@gmail.com', 'Chennai');
INSERT INTO Customers VALUES (7, 'Kiran', 'kiran@gmail.com', 'Pune');
INSERT INTO Customers VALUES (8, 'Meghana', 'meghana@gmail.com', 'Mumbai');

-- Orders
INSERT INTO Orders VALUES (5001, 1, 104, CAST('2025-09-20' AS date), 1, 'Delivered');
INSERT INTO Orders VALUES (5002, 2, 104, CAST('2025-09-20' AS date), 1, 'Delivered');
INSERT INTO Orders VALUES (5003, 3, 103, CAST('2025-09-21' AS date), 1, 'Shipped');
INSERT INTO Orders VALUES (5004, 4, 105, CAST('2025-09-22' AS date), 2, 'Delivered');
INSERT INTO Orders VALUES (5005, 5, 106, CAST('2025-09-23' AS date), 1, 'Pending');
INSERT INTO Orders VALUES (5006, 6, 107, CAST('2025-09-23' AS date), 1, 'Delivered');
INSERT INTO Orders VALUES (5007, 7, 101, CAST('2025-09-24' AS date), 1, 'Delivered');
INSERT INTO Orders VALUES (5008, 8, 102, CAST('2025-09-24' AS date), 1, 'Shipped');

COMMIT;


-- 1. Select all products
SELECT * FROM Products;

-- 2. Select only product name and price
SELECT product_name, price FROM Products;

-- 3. WHERE clause: Find all products under ₹10000
SELECT * FROM Products WHERE price < 10000;

-- 4. WHERE with AND: Electronics under ₹1,00,000
SELECT * FROM Products 
WHERE category = 'Electronics' AND price < 100000;

-- 5. WHERE with OR: Clothing OR price > ₹1,00,000
SELECT * FROM Products 
WHERE category = 'Clothing' OR price > 100000;

-- 6. LIKE: Find customers starting with 'A'
SELECT * FROM Customers 
WHERE customer_name LIKE 'A%';

-- 7. BETWEEN: Products priced between ₹20,000 and ₹1,00,000
SELECT * FROM Products 
WHERE price BETWEEN 20000 AND 100000;

-- 8. IN: Orders placed by Ashlesh, Sony, or Gagana
SELECT * FROM Orders 
WHERE customer_id IN (1, 2, 3);

-- 9. ORDER BY ascending: Customers sorted by city
SELECT * FROM Customers 
ORDER BY city ASC;

-- 10. ORDER BY descending: Products sorted by price (highest first)
SELECT * FROM Products 
ORDER BY price DESC;

-- 11. Top 5 expensive products (SQL Server way)
SELECT TOP 5 *
FROM Products
ORDER BY price DESC;

-- 12. DISTINCT: Unique product categories
SELECT DISTINCT category FROM Products;

-- 13. Aliasing: Product name as Item, price as Cost
SELECT product_name AS Item, price AS Cost 
FROM Products;

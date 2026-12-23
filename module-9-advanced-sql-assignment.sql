-- Module 9 Assignment: Advanced SQL Queries for Data Analysis and Dashboards

-- Step 1: Project Setup

CREATE DATABASE IF NOT EXISTS module9_sql;
USE module9_sql;

-- Create Customers table

CREATE TABLE IF NOT EXISTS Customers (
    Customer_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(100),
    City VARCHAR(100)
);

-- Create Orders table

CREATE TABLE IF NOT EXISTS Orders (
    Order_ID INT PRIMARY KEY,
    Customer_ID INT,
    Product VARCHAR(100),
    Quantity INT,
    Price DECIMAL(10,2),
    FOREIGN KEY (Customer_ID)
        REFERENCES Customers(Customer_ID)
);

-- Insert 10 Customer Records

INSERT INTO Customers
(Customer_ID, Customer_Name, City)
VALUES
(1, 'Rahim', 'Dhaka'),
(2, 'Karim', 'Chattogram'),
(3, 'Ayesha', 'Sylhet'),
(4, 'Nusrat', 'Rajshahi'),
(5, 'Hasan', 'Khulna'),
(6, 'Mim', 'Barishal'),
(7, 'Sadia', 'Rangpur'),
(8, 'Fahim', 'Cumilla'),
(9, 'Tanvir', 'Dhaka'),
(10, 'Nabila', 'Mymensingh')
ON DUPLICATE KEY UPDATE
    Customer_Name = VALUES(Customer_Name),
    City = VALUES(City);

-- Insert 20 Order Records

INSERT INTO Orders
(Order_ID, Customer_ID, Product, Quantity, Price)
VALUES
(1, 1, 'Laptop', 2, 65000),
(2, 2, 'Mobile', 3, 25000),
(3, 3, 'Tablet', 2, 30000),
(4, 4, 'Laptop', 1, 65000),
(5, 5, 'Headphones', 5, 3000),
(6, 6, 'Mobile', 2, 25000),
(7, 7, 'Monitor', 3, 18000),
(8, 8, 'Keyboard', 4, 2500),
(9, 1, 'Mobile', 1, 25000),
(10, 2, 'Laptop', 2, 65000),
(11, 3, 'Headphones', 3, 3000),
(12, 4, 'Tablet', 4, 30000),
(13, 5, 'Monitor', 2, 18000),
(14, 6, 'Keyboard', 6, 2500),
(15, 7, 'Laptop', 1, 65000),
(16, 8, 'Mobile', 2, 25000),
(17, 1, 'Tablet', 3, 30000),
(18, 2, 'Monitor', 2, 18000),
(19, 3, 'Laptop', 1, 65000),
(20, 4, 'Headphones', 4, 3000)
ON DUPLICATE KEY UPDATE
    Customer_ID = VALUES(Customer_ID),
    Product = VALUES(Product),
    Quantity = VALUES(Quantity),
    Price = VALUES(Price);

-- Step 2: INNER JOIN

SELECT
    Customers.Customer_Name,
    Customers.City,
    Orders.Product,
    Orders.Quantity,
    Orders.Price
FROM Customers
INNER JOIN Orders
ON Customers.Customer_ID = Orders.Customer_ID;

-- Step 3: LEFT JOIN

SELECT
    Customers.Customer_Name,
    Customers.City,
    Orders.Product,
    Orders.Quantity,
    Orders.Price
FROM Customers
LEFT JOIN Orders
ON Customers.Customer_ID = Orders.Customer_ID;

-- Step 4: Product-wise Sales Analysis

SELECT
    Product,
    SUM(Quantity * Price) AS Total_Sales
FROM Orders
GROUP BY Product
ORDER BY Total_Sales DESC;

-- Step 5: Product-wise Quantity Analysis

SELECT
    Product,
    SUM(Quantity) AS Total_Quantity
FROM Orders
GROUP BY Product
ORDER BY Total_Quantity DESC;

-- Step 6: Filter Grouped Results

SELECT
    Product,
    SUM(Quantity * Price) AS Total_Sales
FROM Orders
GROUP BY Product
HAVING SUM(Quantity * Price) > 100000;

-- Step 7: Customer-wise Sales Analysis

SELECT
    Customers.Customer_Name,
    SUM(Orders.Quantity * Orders.Price) AS Total_Sales
FROM Customers
INNER JOIN Orders
ON Customers.Customer_ID = Orders.Customer_ID
GROUP BY Customers.Customer_ID, Customers.Customer_Name
ORDER BY Total_Sales DESC;

-- Step 8: Subquery Practice

SELECT
    c.Customer_Name,
    COALESCE(SUM(o.Quantity * o.Price), 0) AS Total_Sales
FROM Customers c
LEFT JOIN Orders o
    ON c.Customer_ID = o.Customer_ID
GROUP BY c.Customer_ID, c.Customer_Name
HAVING Total_Sales > (
    SELECT AVG(Customer_Total)
    FROM (
        SELECT
            COALESCE(SUM(o2.Quantity * o2.Price), 0) AS Customer_Total
        FROM Customers c2
        LEFT JOIN Orders o2
            ON c2.Customer_ID = o2.Customer_ID
        GROUP BY c2.Customer_ID
    ) AS Customer_Sales
)
ORDER BY Total_Sales DESC;

-- Step 9: Final SQL Query

SELECT
    Customers.Customer_Name,
    Orders.Product,
    SUM(Orders.Quantity * Orders.Price) AS Total_Sales
FROM Customers
INNER JOIN Orders
ON Customers.Customer_ID = Orders.Customer_ID
GROUP BY
    Customers.Customer_ID,
    Customers.Customer_Name,
    Orders.Product
ORDER BY Total_Sales DESC;

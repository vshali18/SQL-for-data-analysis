--create database
CREATE DATABASE ecommerce;

--use database
USE ecommerce;

--create customer table
CREATE TABLE Customers(
CustomerID INT PRIMARY KEY,
CustomerName VARCHAR(50),
City VARCHAR(50)
);

--Create Product Table
CREATE TABLE Products(
ProductID INT PRIMARY KEY,
ProductName VARCHAR(50),
Price DECIMAL(10,2)
);

--Create Order Table
CREATE TABLE Orders(
OrderID INT PRIMARY KEY,
CustomerID INT,
ProductID INT,
Quantity INT,
OrderDate DATE
);

--Show Tables
SHOW TABLES;

--Insert Customer Records
INSERT INTO Customers VALUES
(1,'Rahul','Chennai'),
(2,'Priya','Bangalore'),
(3,'Arun','Mumbai');

--Insert Product Records
INSERT INTO Products VALUES
(101,'Laptop',50000),
(102,'Mouse',500),
(103,'Keyboard',1000);

--Insert Order Records
INSERT INTO Orders VALUES
(1,1,101,1,'2025-05-01'),
(2,1,102,2,'2025-05-02'),
(3,2,103,1,'2025-05-03'),
(4,3,101,1,'2025-05-04');

--Display Customer Data
SELECT * FROM Customers;

--WHERE Clause
SELECT * FROM Customers
WHERE City='Chennai';

--ORDER BY Clause
SELECT * FROM Products
ORDER BY Price DESC;

--GROUP BY Clause
SELECT CustomerID,
COUNT(*) AS TotalOrders
FROM Orders
GROUP BY CustomerID;

--INNER JOIN
SELECT
c.CustomerName,
p.ProductName,
o.Quantity
FROM Orders o
INNER JOIN Customers c
ON o.CustomerID=c.CustomerID
INNER JOIN Products p
ON o.ProductID=p.ProductID;

--LEFT JOIN
SELECT
c.CustomerName,
o.OrderID
FROM Customers c
LEFT JOIN Orders o
ON c.CustomerID=o.CustomerID;

--RIGHT JOIN
SELECT
c.CustomerName,
o.OrderID
FROM Customers c
RIGHT JOIN Orders o
ON c.CustomerID=o.CustomerID;

--Subquery
SELECT *
FROM Products
WHERE Price >
(
SELECT AVG(Price)
FROM Products
);

--SUM Function
SELECT SUM(Price)
FROM Products;

--AVG Function
SELECT AVG(Price)
FROM Products;

--Create View
CREATE VIEW Sales_View AS
SELECT
c.CustomerName,
p.ProductName,
o.Quantity
FROM Orders o
JOIN Customers c
ON o.CustomerID=c.CustomerID
JOIN Products p
ON o.ProductID=p.ProductID;

--View Output
SELECT * FROM Sales_View;

--Create Index
CREATE INDEX idx_customer
ON Orders(CustomerID);

--Verify Index
SHOW INDEX FROM Orders;
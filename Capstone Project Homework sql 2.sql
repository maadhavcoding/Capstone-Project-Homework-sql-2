CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    Country VARCHAR(50),
    Email VARCHAR(100)
);


INSERT INTO Customers
(CustomerID, CustomerName, Country, Email)
VALUES
(1, 'Aaron', 'Australia', 'aaron@gmail.com'),
(2, 'Amar', 'India', 'amar@gmail.com'),
(3, 'George', 'USA', 'george@gmail.com'),
(4, 'Aarav', 'UK', 'aarav@gmail.com'),
(5, 'Jordan', 'Canada', 'jordan@gmail.com'),
(6, 'Anita', 'Australia', 'anita@gmail.com'),
(7, 'Victor', 'USA', 'victor@gmail.com'),
(8, 'Arora', 'India', 'arora@gmail.com');


CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    CustomerID INT,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);


INSERT INTO Products
(ProductID, ProductName, Category, Price, CustomerID)
VALUES
(101, 'Laptop', 'Electronics', 1200, 1),
(102, 'Mobile Phone', 'Electronics', 800, 2),
(103, 'Office Chair', 'Furniture', 250, 3),
(104, 'Tablet', 'Electronics', 500, 4),
(105, 'Desk', 'Furniture', 300, 5),
(106, 'Printer', 'Electronics', 400, 6),
(107, 'Monitor', 'Electronics', 350, 7),
(108, 'Keyboard', 'Accessories', 100, 8);


SELECT * FROM Customers;


SELECT *
FROM Customers
WHERE CustomerName LIKE 'A%';


SELECT *
FROM Customers
WHERE CustomerName LIKE '%or%';


SELECT *
FROM Customers
WHERE CustomerName LIKE 'A%'
AND CustomerName LIKE '%or%';


SELECT *
FROM Customers
WHERE Country = 'Australia'
OR Country = 'India';


SELECT
    Customers.CustomerName,
    Customers.Country,
    Products.ProductName,
    Products.Category,
    Products.Price
FROM Customers
INNER JOIN Products
ON Customers.CustomerID = Products.CustomerID;


SELECT
    Country,
    COUNT(*) AS TotalCustomers
FROM Customers
GROUP BY Country;


SELECT
    Country,
    COUNT(*) AS TotalCustomers
FROM Customers
GROUP BY Country
HAVING COUNT(*) > 1;


SELECT
    Customers.CustomerName,
    SUM(Products.Price) AS TotalProductValue
FROM Customers
INNER JOIN Products
ON Customers.CustomerID = Products.CustomerID
GROUP BY Customers.CustomerName;


SELECT *
FROM Products
WHERE Price > 400;


SELECT *
FROM Products
WHERE Category IN ('Electronics', 'Furniture');


SELECT *
FROM Products
ORDER BY Price DESC;

CREATE DATABASE IF NOT EXISTS DataDigger;
USE DataDigger;

-- 1. Customers Table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Address VARCHAR(255)
);

-- 2. Orders Table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT,
    OrderDate DATE NOT NULL,
    TotalAmount DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID) ON DELETE CASCADE
);

-- 3. Products Table
CREATE TABLE Products (
    ProductID INT PRIMARY KEY AUTO_INCREMENT,
    ProductName VARCHAR(100) NOT NULL,
    Price DECIMAL(10, 2) NOT NULL,
    Stock INT NOT NULL
);

-- 4. OrderDetails Table
CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY AUTO_INCREMENT,
    OrderID INT,
    ProductID INT,
    Quantity INT NOT NULL,
    SubTotal DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID) ON DELETE CASCADE,
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID) ON DELETE CASCADE
);
-- 1. Insert at least 5 sample customers into the Customers table
INSERT INTO Customers (CustomerID, Name, Email, Address) VALUES
(1, 'Jay', 'jay@example.com', '12 MG Road, Ahmedabad'),
(2, 'Pooja Shah', 'pooja.s@example.com', '45 Ring Road, Surat'),
(3, 'Yukti Lad ', 'yukti.l@example.com', '78 CG Road, Vadodara'),
(4, 'Jay', 'jay.l@example.com', '23 Station Road, Rajkot'),
(5, 'Vraj Desai', 'vraj.d@example.com', '90 Canal Road, Palsana');

-- 2. Retrieve all customer details
SELECT * FROM Customers;

-- 3. Update a customer's address
UPDATE Customers 
SET Address = '101 New VIP Road, Surat' 
WHERE CustomerID = 2;

-- 4. Delete a customer using their CustomerID
DELETE FROM Customers 
WHERE CustomerID = 5;

-- 5. Display all customers whose name is 'Jay'
SELECT * FROM Customers 
WHERE Name = 'Jay';
-- 1. Insert at least 5 sample orders into the Orders table
INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount) VALUES
(101, 1, CURDATE() - INTERVAL 5 DAY, 2400.00),
(102, 2, CURDATE() - INTERVAL 12 DAY, 1500.00),
(103, 1, CURDATE() - INTERVAL 25 DAY, 850.00),
(104, 3, CURDATE() - INTERVAL 40 DAY, 4200.00),
(105, 4, CURDATE() - INTERVAL 2 DAY, 1200.00);

-- 2. Retrieve all orders made by a specific customer (e.g., CustomerID = 1)
SELECT * FROM Orders 
WHERE CustomerID = 1;

-- 3. Update an order's total amount
UPDATE Orders 
SET TotalAmount = 2600.00 
WHERE OrderID = 101;

-- 4. Delete an order using its OrderID
DELETE FROM Orders 
WHERE OrderID = 104;

-- 5. Retrieve orders placed in the last 30 days
SELECT * FROM Orders 
WHERE OrderDate >= CURDATE() - INTERVAL 30 DAY;

-- 6. Retrieve the highest, lowest, and average order amount using aggregate functions
SELECT 
    MAX(TotalAmount) AS HighestOrderAmount,
    MIN(TotalAmount) AS LowestOrderAmount,
    AVG(TotalAmount) AS AverageOrderAmount
FROM Orders;
-- 1. Insert at least 5 sample products into the Products table
INSERT INTO Products (ProductID, ProductName, Price, Stock) VALUES
(201, 'Wireless Mouse', 750.00, 25),
(202, 'Mechanical Keyboard', 1850.00, 15),
(203, 'USB-C Hub', 1200.00, 0),
(204, '27-inch Monitor', 14500.00, 8),
(205, 'Laptop Stand', 450.00, 30);

-- 2. Retrieve all products sorted by price in descending order
SELECT * FROM Products 
ORDER BY Price DESC;

-- 3. Update the price of a specific product
UPDATE Products 
SET Price = 1950.00 
WHERE ProductID = 202;

-- 4. Delete a product if it's out of stock
DELETE FROM Products 
WHERE Stock = 0;

-- 5. Retrieve products whose price is between ₹500 and ₹2000
SELECT * FROM Products 
WHERE Price BETWEEN 500 AND 2000;

-- 6. Retrieve the most expensive and cheapest product using MAX() and MIN()
SELECT 
    MAX(Price) AS MostExpensivePrice,
    MIN(Price) AS CheapestPrice
FROM Products;

-- (Optional: To view the full product rows for the most expensive and cheapest items)
SELECT * FROM Products 
WHERE Price = (SELECT MAX(Price) FROM Products) 
   OR Price = (SELECT MIN(Price) FROM Products);
-- 1. Insert at least 5 sample records into the OrderDetails table
INSERT INTO OrderDetails (OrderDetailID, OrderID, ProductID, Quantity, SubTotal) VALUES
(301, 101, 201, 2, 1500.00),
(302, 101, 205, 2, 900.00),
(303, 102, 202, 1, 1850.00),
(304, 103, 201, 1, 750.00),
(305, 105, 201, 3, 2250.00);

-- 2. Retrieve all order details for a specific order (e.g., OrderID = 101)
SELECT * FROM OrderDetails 
WHERE OrderID = 101;

-- 3. Calculate the total revenue generated from all orders using SUM()
SELECT SUM(SubTotal) AS TotalRevenue 
FROM OrderDetails;

-- 4. Retrieve the top 3 most ordered products (by total quantity sold)
SELECT 
    p.ProductID,
    p.ProductName,
    SUM(od.Quantity) AS TotalQuantityOrdered
FROM OrderDetails od
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY p.ProductID, p.ProductName
ORDER BY TotalQuantityOrdered DESC
LIMIT 3;

-- 5. Count how many times a specific product has been sold using COUNT() (e.g., ProductID = 201)
SELECT 
    ProductID,
    COUNT(*) AS TimesSold
FROM OrderDetails 
WHERE ProductID = 201
GROUP BY ProductID;


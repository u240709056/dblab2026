-- INSERT

use movie_db;

-- Q1. Insert a new category called 'Electronics'.

INSERT INTO Categories(CategoryName, Description)
VALUES('Electronics', 'Electronic Devices');

SELECT * FROM Categories;

-- Q2. Insert a new supplier named 'Tech Supplies' from Germany.

INSERT INTO Suppliers(SupplierID, SupplierName, ContactName, Address, City, PostalCode, Country, Phone)
VALUES('31', 'Tech Supplies', NULL, NULL, NULL, NULL, 'Germany', NULL);

SELECT * FROM Suppliers
WHERE SupplierID = 31;

-- Q3. Insert a new order for customer Alfreds Futterkiste handled by employee 1.

INSERT INTO Orders(OrderID, CustomerID, EmployeeID, OrderDate, ShipperID)
VALUES('10445', (SELECT CustomerID FROM Customers WHERE CustomerName = 'Alfreds Futterkiste'), 1, CURDATE(), 3);

SELECT * FROM Orders
WHERE OrderID = 10445;

-- UPDATE

-- Q4. Update the country of customer 'Around the Horn' to 'Sweden'.

UPDATE Customers
SET Country = 'Sweden', City = 'Stockholm'
WHERE CustomerName = 'Around the Horn' AND CustomerID = 4;

SELECT * FROM Customers
WHERE CustomerName = 'Around the Horn';

-- Q5. Increase the price of all products in the Dairy Products category by 100%.

UPDATE Products
SET Price = Price * 2
WHERE CategoryID = (SELECT CategoryID FROM Categories WHERE CategoryName = 'Dairy Products');

SELECT * FROM Products;

-- DELETE

-- Q6. Delete the category 'Electronics'.

SET SQL_SAFE_UPDATES = 0;

DELETE FROM Categories
WHERE Category = 'Electronics';

SELECT * FROM Categories;

-- Q7. Delete orders for CustomerID = 69.

SELECT CustomerID, CustomerName, City, Country FROM Customers WHERE CustomerID = 69;

SELECT o.OrderID, o.OrderDate, COUNT(od.OrderDetailID) AS DetailRows
FROM Orders o
JOIN OrderDetails od ON od.OrderID = o.OrderID
WHERE o.CustomerID = 69
GROUP BY o.OrderID, o.OrderDate;

DELETE od FROM OrderDetails od
JOIN Orders o ON od.OrderID = o.OrderID
WHERE o.CustomerID = 69;

DELETE FROM Orders
WHERE CustomerID = 69;

DELETE FROM Customers
WHERE CustomerID = 69;

-- INSERT

-- Q1. Insert a new category called 'Electronics'.

INSERT INTO Categories (CategoryName, Description)
VALUES('Electronics', 'Electronic Devices');

SELECT * FROM Categories;


-- Q2. Insert a new supplier named 'Tech Supplies' from Germany.

INSERT INTO Suppliers (SupplierID, SupplierName, ContactName, Address, City, PostalCode, Country, Phone)
VALUES('30', 'Tech Supplies', 'null', 'null', 'null', 'null', 'Germany', 'null' );

SELECT * FROM Suppliers WHERE SupplierID = '30';


-- Q3. Insert a new order for customer Alfreds Futterkiste handled by employee 1.

INSERT INTO Orders (OrderID, CustomerID, EmployeeID, OrderDate, ShipperID)
VALUES(10444, 
	(SELECT CustomerID FROM Customers WHERE CustomerName = 'Alfreds Futterkiste'), 1, CURDATE(), 3);

SELECT * FROM Orders WHERE OrderID = 10444;

-- UPDATE

-- Q4. Update the country of customer 'Around the Horn' to 'Sweden'.

UPDATE Customers
SET Country = 'Sweden'
WHERE CustomerName = 'Around the Horn' AND CustomerID = 4;

SELECT * FROM Customers WHERE CustomerID = 4;


-- Q5. Increase the price of all products in the Dairy Products category by 100%.

UPDATE Products 
SET Price = Price * 2 
WHERE CategoryID = (SELECT CategoryID FROM Categories WHERE CategoryName = 'Dairy Products');

SELECT * FROM Products WHERE CategoryID = 4;

-- DELETE

-- Q6. Delete the category 'Electronics'.

SET SQL_SAFE_UPDATES = 0;

DELETE FROM Categories 
WHERE CategoryName = 'Electronics';

SELECT * FROM Categories;

-- Q7. Delete orders for CustomerID = 69.

SELECT * FROM Customers WHERE CustomerID = 69; 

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

SELECT * FROM Orders WHERE CustomerID = 69;
SELECT * FROM Customers WHERE CustomerID = 69;


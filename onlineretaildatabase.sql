A.	DatabaseDesign
	-- Database Name:  OnlineRetailDB

B.	Tables:
	-- Customers: Stores customer details.
	-- Products: Stores product details.
	-- Orders: Stores order detail.
	-- OrderItems: Stores details of each item in an order.
	-- Categories: Stores product categories.

C.	Insert Sample Data:
	-- Populate each table with sample data.



CREATE DATABASE onlineretailDB
--USE database
USE onlineretailDB
---create table customers
CREATE TABLE customers(
  customerID INT PRIMARY KEY IDENTITY(1,1),
  firstname  VARCHAR(50),
  lastname VARCHAR(50),
  email VARCHAR(50),
  phone  VARCHAR(50),
  address VARCHAR(100),
  city VARCHAR(50),
  state VARCHAR(50),
  zipcode VARCHAR(50),
  country VARCHAR(50),
  createdate DATETIME DEFAULT GETDATE()
  );

  ---create the products table
  CREATE TABLE products(
   productId INT PRIMARY KEY IDENTITY(1,1),
   productname VARCHAR(50),
   categoryID INT,
   price DECIMAL(10,2),
   stock INT,
   createdAT DATETIME DEFAULT GETDATE ()
   );

   ---create the categories table
CREATE TABLE categories(
  categoryID INT PRIMARY KEY IDENTITY(1,1),
  categoryname VARCHAR(50),
  description VARCHAR(100)
  );
  
  ---create the orders table
  CREATE TABLE orders (
   orderID INT PRIMARY KEY,
   customerID INT,
   orderDate DATETIME DEFAULT  GETDATE (),
   totalamount DECIMAL (10,2),
   FOREIGN KEY (customerID)REFERENCES customers (customerID)
   );

---create the orderitems table
CREATE TABLE orderitems(
   OrederitemID INT PRIMARY KEY IDENTITY (1,1),
   OrderID INT,
   productID INT,
   quntity INT,
   price DECIMAL (10,2),
   FOREIGN KEY (productID) REFERENCES products(productID),
   FOREIGN KEY (OrderID) REFERENCES orders(OrderID)
   );

-- Insert sample data into Categories table
INSERT INTO Categories (CategoryName, Description) 
VALUES 
('Electronics', 'Devices and Gadgets'),
('Clothing', 'Apparel and Accessories'),
('Books', 'Printed and Electronic Books');

SELECT * FROM Categories

-- Insert sample data into Products table
INSERT INTO Products(ProductName, CategoryID, Price, Stock)
VALUES 
('Smartphone', 1, 699.99, 50),
('Laptop', 1, 999.99, 30),
('T-shirt', 2, 19.99, 100),
('Jeans', 2, 49.99, 60),
('Fiction Novel', 3, 14.99, 200),
('Science Journal', 3, 29.99, 150);

SELECT * FROM Products

-- Insert sample data into Customers table
INSERT INTO customers (firstname,lastname,email,phone,address,city,state,zipcode,country)
VALUES
('Sameer', 'Khanna', 'sameer.khanna@example.com', '123-456-7890', '123 Elm St.', 'Springfield', 
'IL', '62701', 'USA'),
('Jane', 'Smith', 'jane.smith@example.com', '234-567-8901', '456 Oak St.', 'Madison', 
'WI', '53703', 'USA'),
('harshad', 'patel', 'harshad.patel@example.com', '345-678-9012', '789 Dalal St.', 'Mumbai', 
'Maharashtra', '41520', 'INDIA');

SELECT * FROM customers

---Insert sample data into orders table
INSERT INTO Orders( orderID,CustomerId, TotalAmount)
VALUES 
(1, 1, 719.98),
(2, 2, 49.99),
(3, 3, 44.98);

SELECT * FROM Orders;

-- Insert sample data into OrderItems table
INSERT INTO OrderItems(OrderID, ProductID, quntity, Price)
VALUES 
(1, 1, 1, 699.99),
(1, 3, 1, 19.99),
(2, 4, 1,  49.99),
(3, 5, 1, 14.99),
(3, 6, 1, 29.99);

SELECT * FROM OrderItems



--Query 1: Retrieve all orders for a specific customer

SELECT o.OrderID,o.OrderDate,o.totalamount,p.productID,p.productname,oi.quntity,oi.price FROM orders AS o
JOIN OrderItems AS oi
ON o.OrderID= oi.OrderID
JOIN products AS p 
ON p.productID=oi.productID
WHERE CustomerID=2;

--Query 2: Find the total sales for each product
SELECT p.ProductID,p.Productname, SUM(o.quntity * p.Price) AS totalsales
FROM Orderitems AS o
JOIN products AS p
ON o.ProductID = p.ProductID
GROUP BY  p.ProductID,p.Productname
ORDER BY totalsales DESC;

--Query 3: Calculate the average order value
SELECT AVG(totalamount) AS totalavragevalue  FROM orders;

--Query 4: List the top 5 customers by total spending
SELECT c.customerID,c.firstname,c.lastname, SUM(o.totalamount) AS totalamount
FROM customers AS c
JOIN orders AS o
ON c.customerID =o.customerID
GROUP BY  c.customerID,c.firstname,c.lastname
ORDER BY totalamount ASC;

----- to insert a product with zero stock
INSERT INTO Products(ProductName, CategoryID, Price, Stock)
VALUES ('Keyboard', 1, 39.99, 0);

--Query 6: List all products that are out of stock, i.e. stock = 0* FROM 
SELECT * FROM products
WHERE stock ='0'

-- with category name
SELECT p.productId,p.productname,c.categoryname FROM products AS p
JOIN categories AS c
ON p.productID = p.productID
WHERE categoryname ='clothing'


--Query 7: Find customers who placed orders in the last 30 days
SELECT c.customerId,c.firstname,c.lastname,c.email,c.phone FROM customers AS c
JOIN orders AS o
ON c.customerId =o.customerID

--Query 8: Calculate the total number of orders placed each month
SELECT YEAR(orderDate) AS orderyear,
       MONTH(orderDate) AS oredermonth,
	   COUNT(orderID) AS totalorder
FROM orders
GROUP BY YEAR(orderDate), MONTH(orderDate);

--Query 9: Retrieve the details of the most recent order
SELECT o.orderID,o.orderDate,o.totalamount,c.firstname,c.lastname FROM orders AS o
JOIN customers AS c
ON o.customerId = c.customerId
ORDER BY orderDate DESC;

--Query 12: Retrieve the total quantity sold for each product
SELECT p.productId,p.productname, SUM (oi.quntity) AS totalquntity
FROM orderItems AS oi
JOIN products AS p
ON oi.productId =p.productId
GROUP BY p.productId,p.productname
ORDER BY p.productname;
 
--Query 13: Find the top 3 most frequently ordered products
SELECT  p.productId, p.productname,COUNT(oi.orderID) AS totalorderID
FROM orderItems AS oi 
JOIN products AS p
ON p.productID = oi.productID
GROUP BY p.productId, p.productname

--Query 18: Calculate the total number of customers from each country
SELECT country ,COUNT(customerID) AS totalcountry
FROM customers
GROUP BY country
ORDER BY totalcountry DESC

-- Let's get started
-- Create a Log Table

CREATE TABLE changelog(
logID INT PRIMARY KEY IDENTITY(1,1),
tablename VARCHAR (50),
operation VARCHAR(50),
recordid INT,
changeDate DATE DEFAULT GETDATE(),
chabgeby VARCHAR (50)
);

/*
==================================================================================
We'll develop a project for a "Fictional Online Retail Company". 
This project will cover creating a database, tables, and indexes, inserting data,
and writing various queries for reporting and data analysis.
==================================================================================

Project Overview: Fictional Online Retail Company
--------------------------------------
A.	Database Design
	-- Database Name: OnlineRetailDB

B.	Tables:
	-- Customers: Stores customer details.
	-- Products: Stores product details.
	-- Orders: Stores order details.
	-- OrderItems: Stores details of each item in an order.
	-- Categories: Stores product categories.

C.	Insert Sample Data:
	-- Populate each table with sample data.

D. Write Queries:
	-- Retrieve data (e.g., customer orders, popular products).
	-- Perform aggregations (e.g., total sales, average order value).
	-- Join tables for comprehensive reports.
	-- Use subqueries and common table expressions (CTEs).
*/

/* LET'S GET STARTED */

-- Create the database
CREATE DATABASE OnlineRetailDB;
GO

-- Use the database
USE OnlineRetailDB;
Go

-- Create the Customers table
CREATE TABLE Customers (
	CustomerID INT PRIMARY KEY IDENTITY(1,1),
	FirstName NVARCHAR(50),
	LastName NVARCHAR(50),
	Email NVARCHAR(100),
	Phone NVARCHAR(50),
	Address NVARCHAR(255),
	City NVARCHAR(50),
	State NVARCHAR(50),
	ZipCode NVARCHAR(50),
	Country NVARCHAR(50),
	CreatedAt DATETIME DEFAULT GETDATE()
);

-- Create the Products table
CREATE TABLE Products (
	ProductID INT PRIMARY KEY IDENTITY(1,1),
	ProductName NVARCHAR(100),
	CategoryID INT,
	Price DECIMAL(10,2),
	Stock INT,
	CreatedAt DATETIME DEFAULT GETDATE()
);

-- Create the Categories table
CREATE TABLE Categories (
	CategoryID INT PRIMARY KEY IDENTITY(1,1),
	CategoryName NVARCHAR(100),
	Description NVARCHAR(255)
);

-- Create the Orders table
CREATE TABLE Orders (
	OrderId INT PRIMARY KEY IDENTITY(1,1),
	CustomerId INT,
	OrderDate DATETIME DEFAULT GETDATE(),
	TotalAmount DECIMAL(10,2),
	FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- Alter / Rename the Column Name
EXEC sp_rename 'OnlineRetailDB.dbo.Orders.CustomerId', 'CustomerID', 'COLUMN'; 

-- Create the OrderItems table
CREATE TABLE OrderItems (
	OrderItemID INT PRIMARY KEY IDENTITY(1,1),
	OrderID INT,
	ProductID INT,
	Quantity INT,
	Price DECIMAL(10,2),
	FOREIGN KEY (ProductID) REFERENCES Products(ProductID),
	FOREIGN KEY (OrderId) REFERENCES Orders(OrderID)
);

-- Insert sample data into Categories table
INSERT INTO Categories (CategoryName, Description) 
VALUES 
('Electronics', 'Devices and Gadgets'),
('Clothing', 'Apparel and Accessories'),
('Books', 'Printed and Electronic Books');

-- Insert sample data into Products table
INSERT INTO Products(ProductName, CategoryID, Price, Stock)
VALUES 
('Smartphone', 1, 699.99, 50),
('Laptop', 1, 999.99, 30),
('T-shirt', 2, 19.99, 100),
('Jeans', 2, 49.99, 60),
('Fiction Novel', 3, 14.99, 200),
('Science Journal', 3, 29.99, 150);

-- Insert sample data into Customers table
INSERT INTO Customers(FirstName, LastName, Email, Phone, Address, City, State, ZipCode, Country)
VALUES 
('Sameer', 'Khanna', 'sameer.khanna@example.com', '123-456-7890', '123 Elm St.', 'Springfield', 
'IL', '62701', 'USA'),
('Jane', 'Smith', 'jane.smith@example.com', '234-567-8901', '456 Oak St.', 'Madison', 
'WI', '53703', 'USA'),
('harshad', 'patel', 'harshad.patel@example.com', '345-678-9012', '789 Dalal St.', 'Mumbai', 
'Maharashtra', '41520', 'INDIA');

-- Insert sample data into Orders table
INSERT INTO Orders(CustomerId, OrderDate, TotalAmount)
VALUES 
(1, GETDATE(), 719.98),
(2, GETDATE(), 49.99),
(3, GETDATE(), 44.98);

-- Insert sample data into OrderItems table
INSERT INTO OrderItems(OrderID, ProductID, Quantity, Price)
VALUES 
(1, 1, 1, 699.99),
(1, 3, 1, 19.99),
(2, 4, 1,  49.99),
(3, 5, 1, 14.99),
(3, 6, 1, 29.99);


--Query 1: Retrieve all orders for a specific customer
SELECT o.OrderID, o.OrderDate, o.TotalAmount, oi.ProductID, p.ProductName, oi.Quantity, oi.Price
FROM Orders o
JOIN OrderItems oi ON o.OrderId = oi.OrderID
JOIN Products p ON oi.ProductID = p.ProductID
WHERE o.CustomerID = 1;

--Query 2: Find the total sales for each product
SELECT p.ProductID, p.ProductName, SUM(oi.Quantity * oi.Price) AS TotalSales
FROM OrderItems oi
JOIN Products p 
ON oi.ProductID = p.ProductID
GROUP BY p.ProductID, p.ProductName
ORDER BY TotalSales DESC;


--Query 3: Calculate the average order value
SELECT AVG(TotalAmount) AS AverageOrderValue FROM Orders;

--Query 4: List the top 5 customers by total spending
SELECT CustomerID, FirstName, LastName, TotalSpent, rn
FROM
(SELECT c.CustomerID, c.FirstName, c.LastName, SUM(o.TotalAmount) AS TotalSpent,
ROW_NUMBER() OVER (ORDER BY SUM(o.TotalAmount) DESC) AS rn
FROM Customers c
JOIN Orders o
ON c.CustomerID = o.CustomerId
GROUP BY c.CustomerID, c.FirstName, c.LastName)
sub WHERE rn <= 5;

--Query 5: Retrieve the most popular product category
SELECT CategoryID, CategoryName, TotalQuantitySold, rn
FROM (
SELECT c.CategoryID, c.CategoryName, SUM(oi.Quantity) AS TotalQuantitySold,
ROW_NUMBER() OVER (ORDER BY SUM(oi.Quantity) DESC) AS rn
FROM OrderItems oi
JOIN Products p 
ON oi.ProductID = p.ProductID
JOIN Categories c
ON p.CategoryID = c.CategoryID
GROUP BY c.CategoryID, c.CategoryName) sub
WHERE rn = 1;


----- to insert a product with zero stock
INSERT INTO Products(ProductName, CategoryID, Price, Stock)
VALUES ('Keyboard', 1, 39.99, 0);

--Query 6: List all products that are out of stock, i.e. stock = 0
SELECT * FROM Products WHERE Stock = 0;

SELECT ProductID, ProductName, Stock FROM Products WHERE Stock = 0;

-- with category name
SELECT p.ProductID, p.ProductName, c.CategoryName, p.Stock 
FROM Products p JOIN Categories c
ON p.CategoryID = c.CategoryID
WHERE Stock = 0;

--Query 7: Find customers who placed orders in the last 30 days
SELECT c.CustomerID, c.FirstName, c.LastName, c.Email, c.Phone
FROM Customers c JOIN Orders o
ON c.CustomerID = o.CustomerID
WHERE o.OrderDate >= DATEADD(DAY, -30, GETDATE());

--Query 8: Calculate the total number of orders placed each month
SELECT YEAR(OrderDate) as OrderYear,
MONTH(OrderDate) as OrderMonth,
COUNT(OrderID) as TotalOrders
FROM Orders
GROUP BY YEAR(OrderDate), MONTH(OrderDate)
ORDER BY OrderYear, OrderMonth;

--Query 9: Retrieve the details of the most recent order
SELECT TOP 1 o.OrderID, o.OrderDate, o.TotalAmount, c.FirstName, c.LastName
FROM Orders o JOIN Customers c
ON o.CustomerID = c.CustomerID
ORDER BY o.OrderDate DESC;

--Query 10: Find the average price of products in each category
-- FYR: Query 6
-- SELECT p.ProductID, p.ProductName, c.CategoryName, p.Stock 
-- FROM Products p JOIN Categories c
-- ON p.CategoryID = c.CategoryID
-- WHERE Stock = 0;
SELECT c.CategoryID, c.CategoryName, AVG(p.Price) as AveragePrice 
FROM Categories c JOIN Products p
ON c.CategoryID = p.ProductID
GROUP BY c.CategoryID, c.CategoryName;

--Query 11: List customers who have never placed an order
SELECT c.CustomerID, c.FirstName, c.LastName, c.Email, c.Phone, O.OrderID, o.TotalAmount
FROM Customers c LEFT OUTER JOIN Orders o
ON c.CustomerID = o.CustomerID
WHERE o.OrderId IS NULL;

--Query 12: Retrieve the total quantity sold for each product
SELECT p.ProductID, p.ProductName, SUM(oi.Quantity) AS TotalQuantitySold
FROM OrderItems oi JOIN Products p
ON oi.ProductID = p.ProductID
GROUP BY p.ProductID, p.ProductName
ORDER BY p.ProductName;

--Query 13: Calculate the total revenue generated from each category
SELECT c.CategoryID, c.CategoryName, SUM(oi.Quantity * oi.Price) AS TotalRevenue
FROM OrderItems oi JOIN Products p
ON oi.ProductID = p.ProductID
JOIN Categories c
ON c.CategoryID = p.CategoryID
GROUP BY c.CategoryID, c.CategoryName
ORDER BY TotalRevenue DESC;

--Query 14: Find the highest-priced product in each category
SELECT c.CategoryID, c.CategoryName, p1.ProductID, p1.ProductName, p1.Price
FROM Categories c JOIN Products p1
ON c.CategoryID = p1.CategoryID
WHERE p1.Price = (SELECT Max(Price) FROM Products p2 WHERE p2.CategoryID = p1.CategoryID)
ORDER BY p1.Price DESC;

--Query 15: Retrieve orders with a total amount greater than a specific value (e.g., $500)
SELECT o.OrderID, c.CustomerID, c.FirstName, c.LastName, o.TotalAmount
FROM Orders o JOIN Customers c
ON o.CustomerID = c.CustomerID
WHERE o.TotalAmount >= 49.99
ORDER BY o.TotalAmount DESC;

--Query 16: List products along with the number of orders they appear in
SELECT p.ProductID, p.ProductName, COUNT(oi.OrderID) as OrderCount
FROM Products p JOIN OrderItems oi
ON p.ProductID = oi.ProductID
GROUP BY p.ProductID, p.ProductName
ORDER BY OrderCount DESC;

--Query 17: Find the top 3 most frequently ordered products
SELECT TOP 3 p.ProductID, p.ProductName, COUNT(oi.OrderID) AS OrderCount
FROM OrderItems oi JOIN  Products p
ON oi.ProductID = p.ProductID
GROUP BY  p.ProductID, p.ProductName
ORDER BY OrderCount DESC;

--Query 18: Calculate the total number of customers from each country
SELECT Country, COUNT(CustomerID) AS TotalCustomers
FROM Customers GROUP BY Country ORDER BY TotalCustomers DESC;

--Query 19: Retrieve the list of customers along with their total spending
SELECT c.CustomerID, c.FirstName, c.LastName, SUM(o.TotalAmount) AS TotalSpending
FROM Customers c JOIN Orders o
ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.FirstName, c.LastName;


--Query 20: List orders with more than a specified number of items (e.g., 5 items)
SELECT o.OrderID, c.CustomerID, c.FirstName, c.LastName, COUNT(oi.OrderItemID) AS NumberOfItems
FROM Orders o JOIN OrderItems oi
ON o.OrderID = oi.OrderID
JOIN Customers c 
ON o.CustomerID = c.CustomerID
GROUP BY o.OrderID, c.CustomerID, c.FirstName, c.LastName
HAVING COUNT(oi.OrderItemID) >= 1
ORDER BY NumberOfItems;

/*
===========================
LOG MAINTENANCE
===========================
Let's create additional queries that involve updating, deleting, and maintaining logs of these operations 
in the OnlineRetailDB database. 

To automatically log changes in the database, you can use triggers in SQL Server. 
Triggers are special types of stored procedures that automatically execute in response 
to certain events on a table, such as INSERT, UPDATE, or DELETE.

Here’s how you can create triggers to log INSERT, UPDATE, and DELETE operations 
for the tables in the OnlineRetailDB.

We'll start by adding a table to keep logs of updates and deletions.

Step 1: Create a Log Table
Step 2: Create Triggers for Each Table
	
	A. Triggers for Products Table
		-- Trigger for INSERT on Products table
		-- Trigger for UPDATE on Products table
		-- Trigger for DELETE on Products table

	B. Triggers for Customers Table
		-- Trigger for INSERT on Customers table
		-- Trigger for UPDATE on Customers table
		-- Trigger for DELETE on Customers table
*/

-- Let's get started

-- Create a Log Table
CREATE TABLE ChangeLog (
	LogID INT PRIMARY KEY IDENTITY(1,1),
	TableName NVARCHAR(50),
	Operation NVARCHAR(10),
	RecordID INT,
	ChangeDate DATETIME DEFAULT GETDATE(),
	ChangedBy NVARCHAR(100)
);
GO

-- A. Triggers for Products Table
-- Trigger for INSERT on Products table
 
CREATE TRIGGER trg_Insert_Product
ON Products
AFTER INSERT
AS
BEGIN
	
	INSERT INTO ChangeLog (Tablename, Operation, RecordID, ChangedBy )
	SELECT 'Products', 'INSERT', inserted.ProductID, SYSTEM_USER
	FROM inserted;

	PRINT 'INSERT operation logged for Products table.';
END;
GO

===============================
Implementing Indexes
===============================

--Let's create indexes for the OnlineRetailDB database to improve query performance.
A. Indexes on Categories Table
	1. Clustered Index on CategoryID: Usually created with the primary key.
*/
USE onlineretailDB;
GO
CREATE CLUSTERED INDEX ind_categories_categoryID
ON categories (categoryID)


B.   Indexes on products table 
   1.clustered on productID: Thise is usually created automatically when the primary key is defiend.
   2. Non- clustered Index on categoryID: to speed up queries filtering by categoryID.
   3.Non-clustered Index On price: to speed up queries filtering or sorting by price 


--Drop forign key constraint from orderTtems Table 

 ALTER TABLE Orderitems DROP CONSTRAINT FK__orderitem__produ__5535A963;

 --Clustered Index on Products table (productID)
 CREATE CLUSTERED INDEX inx_products_productId
 ON Products (productId)
 
 --2. Non-Clustered Index on CategoryID: To speed up queries filtering by CategoryID.
 CREATE INDEX idx_products_categoryID
 ON Products (categoryID)
 GO

 -- Non-Clustered Index on Price: To speed up queries filtering or sorting by Price.
CREATE NONCLUSTERED INDEX IDX_Products_Price
ON Products(Price);
GO

-- Recreate Foreign Key Constraint on OrderItems (ProductID Column)
ALTER TABLE OrderItems ADD CONSTRAINT FK_OrderItems_Products
FOREIGN KEY (ProductID) REFERENCES Products(ProductID);
GO

/*
C. Indexes on Orders Table
	1. Clustered Index on OrderID: Usually created with the primary key.
	2. Non-Clustered Index on CustomerID: To speed up queries filtering by CustomerID.
	3. Non-Clustered Index on OrderDate: To speed up queries filtering or sorting by OrderDate.
*/

-- Drop Foreign Key Constraint from OrderItems Table - OrderID
ALTER TABLE OrderItems DROP CONSTRAINT FK__OrderItem__Order__44FF419A;

-- Clustered Index on OrderID
CREATE CLUSTERED INDEX IDX_Orders_OrderID
ON Orders(OrderID);
GO

-- Non-Clustered Index on CustomerID: To speed up queries filtering by CustomerID.
CREATE NONCLUSTERED INDEX IDX_Orders_CustomerID
ON Orders(CustomerID);
GO

--  Non-Clustered Index on OrderDate: To speed up queries filtering or sorting by OrderDate.
CREATE NONCLUSTERED INDEX IDX_Orders_OrderDate
ON Orders(OrderDate);
GO

-- Recreate Foreign Key Constraint on OrderItems (OrderID Column)
ALTER TABLE OrderItems ADD CONSTRAINT FK_OrderItems_OrderID
FOREIGN KEY (OrderID) REFERENCES Orders(OrderID);
GO

/*
D. Indexes on OrderItems Table
	1. Clustered Index on OrderItemID: Usually created with the primary key.
	2. Non-Clustered Index on OrderID: To speed up queries filtering by OrderID.
	3. Non-Clustered Index on ProductID: To speed up queries filtering by ProductID.
*/

-- Clustered Index on OrderItemID
CREATE CLUSTERED INDEX IDX_OrderItems_OrderItemID
ON OrderItems(OrderItemID);
GO

-- Non-Clustered Index on OrderID: To speed up queries filtering by OrderID.
CREATE NONCLUSTERED INDEX IDX_OrderItems_OrderID
ON OrderItems(OrderID);
GO

--  Non-Clustered Index on ProductID: To speed up queries filtering by ProductID.
CREATE NONCLUSTERED INDEX IDX_OrderItems_ProductID
ON OrderItems(ProductID);
GO


/*

E. Indexes on Customers Table
	1. Clustered Index on CustomerID: Usually created with the primary key.
	2. Non-Clustered Index on Email: To speed up queries filtering by Email.
	3. Non-Clustered Index on Country: To speed up queries filtering by Country.
*/

-- Drop Foreign Key Constraint from Orders Table - CustomerID
ALTER TABLE Orders DROP CONSTRAINT FK__Orders__Customer__403A8C7D;

-- Clustered Index on CustomerID
CREATE CLUSTERED INDEX IDX_Customers_CustomerID
ON Customers(CustomerID);
GO

-- Non-Clustered Index on Email: To speed up queries filtering by Email.
CREATE NONCLUSTERED INDEX IDX_Customers_Email
ON Customers(Email);
GO

--  Non-Clustered Index on Country: To speed up queries filtering by Country.
CREATE NONCLUSTERED INDEX IDX_Customers_Country
ON Customers(Country);
GO

-- Recreate Foreign Key Constraint on Orders (CustomerID Column)
ALTER TABLE Orders ADD CONSTRAINT FK_Orders_CustomerID
FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID);
GO


===============================
Implementing Views
===============================

-- Views are virtual tables that represent the result of a query. 
	They can simplify complex queries and enhance security by restricting access to specific data.

-- View for Product Details: A view combining product details with category names.
	CREATE VIEW vw_productcategory AS 
	SELECT p.ProductID,p.Productname,p.price,p.stock,c.categoryname FROM Products AS p
	INNER JOIN Categories AS c
	ON p.categoryID = c.categoryID
	GO

-- Display product details with category names using view
SELECT * FROM vw_productcategory;

-- View for Customer Orders : A view to get a summary of orders placed by each customer.
CREATE VIEW vw_customerorder AS 
SELECT c.CustomerID,c.firstname,c.lastname,COUNT(orderID) AS totalorder
FROM Orders AS o
INNER JOIN Customers AS c
ON o.CustomerID = c.CustomerID
GROUP BY  c.CustomerID,c.firstname,c.lastname;

-- View for Recent Orders: A view to display orders placed in the last 30 days.
CREATE VIEW vw_ordercustomerorderitem AS
SELECT o.OrderID,o.OrderDate,c.CustomerID,c.firstname,c.lastname,
SUM (oi.quntity * oi.price) AS orderamount
FROM Customers AS c 
INNER JOIN Orders AS o
INNER JOIN Orderitems AS oi ON o.OrderID = oi.OrderID
ON c.CustomerID = o.CustomerID
GROUP BY  o.OrderID,o.OrderDate,c.CustomerID,c.firstname,c.lastname
GO

--Using the vw_ProductDetails view to find products priced between $100 and $500.
SELECT * FROM vw_productcategory
WHERE stock BETWEEN 50 AND 100;

--Using the vw_ProductDetails view to count the number of products in each category.
SELECT Categoryname, COUNT(ProductID) AS productcount
FROM vw_productcategory
GROUP BY Categoryname;

--Using the vw_CustomerOrders view to find customers who have placed more than 1 orders.
SELECT * FROM vw_customerorder WHERE CustomerID > 1;

--Using the vw_RecentOrders view to find recent orders where the total amount is greater than $1000.
SELECT * FROM vw_productcategory WHERE stock <150
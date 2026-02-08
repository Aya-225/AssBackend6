--1- Create the required tables for the retail store database
CREATE DATABASE RetailStoreDB;
USE RetailStoreDB;


CREATE TABLE Suppliers (
    SupplierID INT AUTO_INCREMENT PRIMARY KEY,
    SupplierName VARCHAR(255) NOT NULL,
    ContactNumber VARCHAR(20)
);


CREATE TABLE Products (
    ProductID INT AUTO_INCREMENT PRIMARY KEY,
    ProductName VARCHAR(255) NOT NULL,
    Price DECIMAL(10,2),
    StockQuantity INT,
    SupplierID INT,
    FOREIGN KEY (SupplierID) REFERENCES Suppliers(SupplierID)
);


CREATE TABLE Sales (
    SaleID INT AUTO_INCREMENT PRIMARY KEY,
    ProductID INT,
    QuantitySold INT,
    SaleDate DATE,
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- 2
ALTER TABLE Products
ADD COLUMN Category VARCHAR(50);

-- 3 
ALTER TABLE Products
DROP COLUMN Category;

-- 4
ALTER TABLE Suppliers
MODIFY COLUMN ContactNumber VARCHAR(15);

-- 5
ALTER TABLE Products
MODIFY COLUMN ProductName VARCHAR(255) NOT NULL;

-- 6) a
INSERT INTO Suppliers (SupplierName, ContactNumber)
VALUES ('FreshFoods', '01001234567');

-- 6) b
INSERT INTO Products (ProductName, Price, StockQuantity, SupplierID)
VALUES
('Milk', 15.00, 50, 1),
('Bread', 10.00, 30, 1),
('Eggs', 20.00, 40, 1);

--6) c)
INSERT INTO Sales (ProductID, QuantitySold, SaleDate)
VALUES (1, 2, '2025-05-20');

--7
UPDATE Products
SET Price = 25.00
WHERE ProductName = 'Bread';

--8
DELETE FROM Products
WHERE ProductName = 'Eggs';

--9
SELECT ProductID, SUM(QuantitySold) AS TotalSold
FROM Sales
GROUP BY ProductID;

--10
SELECT * FROM Products
ORDER BY StockQuantity DESC
LIMIT 1;

--11
SELECT * FROM Suppliers
WHERE SupplierName LIKE 'F%';

--12
SELECT * FROM Products
WHERE ProductID NOT IN (
    SELECT ProductID FROM Sales
);

--13
SELECT p.ProductName, s.QuantitySold, s.SaleDate
FROM Sales s
JOIN Products p ON s.ProductID = p.ProductID;


--14
CREATE USER 'store_manager'@'localhost' IDENTIFIED BY 'password123';
GRANT SELECT, INSERT, UPDATE ON RetailStoreDB.* TO 'store_manager'@'localhost';

--15
REVOKE UPDATE ON RetailStoreDB.* FROM 'store_manager'@'localhost';

--16
GRANT DELETE ON RetailStoreDB.Sales TO 'store_manager'@'localhost';

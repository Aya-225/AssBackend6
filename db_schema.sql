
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


INSERT INTO Suppliers (SupplierName, ContactNumber)
VALUES 
('Aya Store', '0123456789'),
('Sara Supplies', '0109876543');


SELECT * FROM Suppliers;


INSERT INTO Products (ProductName, Price, StockQuantity, SupplierID)
VALUES
('Notebook', 25.50, 100, 1),
('Pen', 5.00, 200, 2),
('Eraser', 2.50, 150, 1);


SELECT * FROM Products;


INSERT INTO Sales (ProductID, QuantitySold, SaleDate)
VALUES
(1, 5, '2026-02-07'),
(2, 10, '2026-02-06'),
(3, 3, '2026-02-07');

SELECT * FROM Sales;

--Tabela de Categorias
CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(100),
    Description VARCHAR(255)
);

--Tabela de Fornecedores
CREATE TABLE Suppliers (
    SupplierID INT PRIMARY KEY,
    SupplierName VARCHAR(100),
    ContactName VARCHAR(100),
    Address VARCHAR(255),
    City VARCHAR(100),
    PostalCode VARCHAR(20),
    Country VARCHAR(100),
    Phone VARCHAR(50)
);

--Tabela de Transportadoras
CREATE TABLE Shippers (
    ShipperID INT PRIMARY KEY,
    ShipperName VARCHAR(100),
    Phone VARCHAR(50)
);

--Tabela de Produtos
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    SupplierID INT,
    CategoryID INT,
    Unit VARCHAR(100),
    Price DECIMAL(10, 2),
    FOREIGN KEY (SupplierID) REFERENCES Suppliers(SupplierID),
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);

--Tabela de Pedidos
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    EmployeeID INT,
    OrderDate DATE,
    ShipperID INT,
    FOREIGN KEY (ShipperID) REFERENCES Shippers(ShipperID)
);

--Tabela Intermediária de Itens do Pedido
CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

--Exercício 1
SELECT p.ProductName, s.SupplierName, s.Country
FROM Products p
INNER JOIN Suppliers s ON p.SupplierID = s.SupplierID
WHERE p.CategoryID = 2;

--Exercício 2
SELECT o.OrderID, o.OrderDate, s.ShipperName
FROM Orders o
INNER JOIN Shippers s ON o.ShipperID = s.ShipperID;

--Exercício 3
SELECT p.ProductName, s.City
FROM Products p
INNER JOIN Suppliers s ON p.SupplierID = s.SupplierID
WHERE p.Price > 50;

--Exercício 4
SELECT o.OrderID, s.ShipperName
FROM Orders o
INNER JOIN Shippers s ON o.ShipperID = s.ShipperID
WHERE s.ShipperName = 'Speedy Express';

--Exercício 5
SELECT p.ProductName, s.SupplierName
FROM Products p
INNER JOIN Suppliers s ON p.SupplierID = s.SupplierID
WHERE s.Country IN ('Brazil', 'USA');

--Exercício 6
SELECT o.OrderID, o.OrderDate, s.Phone
FROM Orders o
INNER JOIN Shippers s ON o.ShipperID = s.ShipperID
WHERE o.OrderDate BETWEEN '2023-01-01' AND '2023-12-31';

--Exercício 7
SELECT s.SupplierName, p.ProductName
FROM Products p
INNER JOIN Suppliers s ON p.SupplierID = s.SupplierID
WHERE p.Price BETWEEN 10 AND 20;

--Exercício 8
SELECT o.OrderID, s.ShipperName
FROM Orders o
INNER JOIN Shippers s ON o.ShipperID = s.ShipperID
ORDER BY s.ShipperName ASC;

--Exercício 9
SELECT s.SupplierName, p.ProductName
FROM Suppliers s
LEFT JOIN Products p ON s.SupplierID = p.SupplierID;

--Exercício 10
SELECT s.ShipperName, COUNT(o.OrderID) AS TotalOrders
FROM Shippers s
LEFT JOIN Orders o ON s.ShipperID = o.ShipperID
GROUP BY s.ShipperName;

--Exercício 11
SELECT p.ProductName, s.SupplierName
FROM Products p
RIGHT JOIN Suppliers s ON p.SupplierID = s.SupplierID;

--Exercício 12
SELECT s.SupplierName, p.ProductName
FROM Suppliers s
LEFT JOIN Products p ON s.SupplierID = p.SupplierID
WHERE s.Country = 'Germany';

--Exercício 13
SELECT s.ShipperName, o.OrderID
FROM Orders o
RIGHT JOIN Shippers s ON o.ShipperID = s.ShipperID;

--Exercício 14
SELECT p.ProductName, s.SupplierName, sh.ShipperName
FROM OrderDetails od
INNER JOIN Orders o ON od.OrderID = o.OrderID
INNER JOIN Products p ON od.ProductID = p.ProductID
INNER JOIN Suppliers s ON p.SupplierID = s.SupplierID
INNER JOIN Shippers sh ON o.ShipperID = sh.ShipperID
WHERE o.OrderID = 10248;

--Exercício 15
SELECT s.SupplierName, s.City, o.OrderDate
FROM OrderDetails od
INNER JOIN Products p ON od.ProductID = p.ProductID
INNER JOIN Suppliers s ON p.SupplierID = s.SupplierID
INNER JOIN Orders o ON od.OrderID = o.OrderID
INNER JOIN Shippers sh ON o.ShipperID = sh.ShipperID
WHERE sh.ShipperName = 'United Package';

--Exercício 16
SELECT s.SupplierName, p.ProductName
FROM Suppliers s
INNER JOIN Products p ON s.SupplierID = p.SupplierID
LEFT JOIN OrderDetails od ON p.ProductID = od.ProductID
WHERE od.OrderID IS NULL;

--Exercício 17
SELECT s.ContactName, p.ProductName
FROM Products p
INNER JOIN Suppliers s ON p.SupplierID = s.SupplierID
WHERE p.CategoryID IN (1, 3, 5) 
AND s.Country = 'UK';

--Exercício 18
SELECT s.SupplierName, COUNT(DISTINCT od.OrderID) AS TotalOrders
FROM Suppliers s
INNER JOIN Products p ON s.SupplierID = p.SupplierID
INNER JOIN OrderDetails od ON p.ProductID = od.ProductID
GROUP BY s.SupplierName;

--Exercício 19
SELECT p.ProductName, p.CategoryID, s.SupplierName
FROM Products p
INNER JOIN Suppliers s ON p.SupplierID = s.SupplierID
WHERE p.Price > (SELECT AVG(Price) FROM Products);

--Exercício 20
SELECT o.OrderID, s.SupplierName, sh.ShipperName
FROM Orders o
INNER JOIN OrderDetails od ON o.OrderID = od.OrderID
INNER JOIN Products p ON od.ProductID = p.ProductID
INNER JOIN Suppliers s ON p.SupplierID = s.SupplierID
INNER JOIN Shippers sh ON o.ShipperID = sh.ShipperID;

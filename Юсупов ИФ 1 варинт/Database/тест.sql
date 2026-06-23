IF DB_ID(N'BurgerPlusExamDB') IS NULL
BEGIN
    CREATE DATABASE BurgerPlusExamDB;
END
GO

USE BurgerPlusExamDB;
GO

IF OBJECT_ID(N'dbo.OrderItems', N'U') IS NOT NULL DROP TABLE dbo.OrderItems;
IF OBJECT_ID(N'dbo.Orders', N'U') IS NOT NULL DROP TABLE dbo.Orders;
IF OBJECT_ID(N'dbo.ProductMaterials', N'U') IS NOT NULL DROP TABLE dbo.ProductMaterials;
IF OBJECT_ID(N'dbo.Production', N'U') IS NOT NULL DROP TABLE dbo.Production;
IF OBJECT_ID(N'dbo.Materials', N'U') IS NOT NULL DROP TABLE dbo.Materials;
IF OBJECT_ID(N'dbo.Products', N'U') IS NOT NULL DROP TABLE dbo.Products;
IF OBJECT_ID(N'dbo.Customers', N'U') IS NOT NULL DROP TABLE dbo.Customers;
IF OBJECT_ID(N'dbo.Users', N'U') IS NOT NULL DROP TABLE dbo.Users;
GO

CREATE TABLE dbo.Customers (
    CustomerId INT IDENTITY(1,1) PRIMARY KEY,
    CustomerCode NVARCHAR(20) NOT NULL UNIQUE,
    CustomerName NVARCHAR(150) NOT NULL,
    INN NVARCHAR(20) NULL,
    Address NVARCHAR(250) NULL,
    Phone NVARCHAR(30) NULL,
    IsSalesman BIT NOT NULL DEFAULT 0,
    IsBuyer BIT NOT NULL DEFAULT 0
);

CREATE TABLE dbo.Products (
    ProductId INT IDENTITY(1,1) PRIMARY KEY,
    ProductCode NVARCHAR(30) NULL UNIQUE,
    ProductName NVARCHAR(150) NOT NULL,
    Unit NVARCHAR(20) NOT NULL,
    SalePrice DECIMAL(10,2) NOT NULL DEFAULT 0
);

CREATE TABLE dbo.Materials (
    MaterialId INT IDENTITY(1,1) PRIMARY KEY,
    MaterialCode NVARCHAR(30) NULL UNIQUE,
    MaterialName NVARCHAR(150) NOT NULL,
    Unit NVARCHAR(20) NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    CONSTRAINT CK_Materials_Price CHECK (Price >= 0)
);

CREATE TABLE dbo.ProductMaterials (
    ProductMaterialId INT IDENTITY(1,1) PRIMARY KEY,
    ProductId INT NOT NULL,
    MaterialId INT NOT NULL,
    ConsumptionRate DECIMAL(10,3) NOT NULL,
    CONSTRAINT FK_ProductMaterials_Products FOREIGN KEY (ProductId) REFERENCES dbo.Products(ProductId),
    CONSTRAINT FK_ProductMaterials_Materials FOREIGN KEY (MaterialId) REFERENCES dbo.Materials(MaterialId),
    CONSTRAINT CK_ProductMaterials_ConsumptionRate CHECK (ConsumptionRate > 0),
    CONSTRAINT UQ_ProductMaterials UNIQUE (ProductId, MaterialId)
);

CREATE TABLE dbo.Orders (
    OrderId INT IDENTITY(1,1) PRIMARY KEY,
    OrderNumber NVARCHAR(30) NOT NULL,
    CustomerId INT NOT NULL,
    OrderDate DATE NOT NULL,
    CONSTRAINT FK_Orders_Customers FOREIGN KEY (CustomerId) REFERENCES dbo.Customers(CustomerId)
);

CREATE TABLE dbo.OrderItems (
    OrderItemId INT IDENTITY(1,1) PRIMARY KEY,
    OrderId INT NOT NULL,
    ProductId INT NOT NULL,
    Quantity DECIMAL(10,3) NOT NULL,
    Unit NVARCHAR(20) NOT NULL,
    SalePrice DECIMAL(10,2) NOT NULL DEFAULT 0,
    CONSTRAINT FK_OrderItems_Orders FOREIGN KEY (OrderId) REFERENCES dbo.Orders(OrderId),
    CONSTRAINT FK_OrderItems_Products FOREIGN KEY (ProductId) REFERENCES dbo.Products(ProductId),
    CONSTRAINT CK_OrderItems_Quantity CHECK (Quantity > 0)
);

CREATE TABLE dbo.Production (
    ProductionId INT IDENTITY(1,1) PRIMARY KEY,
    ProductionNumber NVARCHAR(30) NOT NULL,
    ProductId INT NOT NULL,
    Quantity DECIMAL(10,3) NOT NULL,
    Unit NVARCHAR(20) NOT NULL,
    ProductionDate DATE NOT NULL,
    CONSTRAINT FK_Production_Products FOREIGN KEY (ProductId) REFERENCES dbo.Products(ProductId),
    CONSTRAINT CK_Production_Quantity CHECK (Quantity > 0)
);

CREATE TABLE dbo.Users (
    UserId INT IDENTITY(1,1) PRIMARY KEY,
    Login NVARCHAR(50) NOT NULL UNIQUE,
    Password NVARCHAR(100) NOT NULL,
    Role NVARCHAR(30) NOT NULL,
    IsBlocked BIT NOT NULL DEFAULT 0,
    FailedAttempts INT NOT NULL DEFAULT 0,
    CONSTRAINT CK_Users_Role CHECK (Role IN (N'Администратор', N'Пользователь'))
);
GO

USE BurgerPlusExamDB;
GO

INSERT INTO dbo.Customers (CustomerCode, CustomerName, INN, Address, Phone, IsSalesman, IsBuyer)
VALUES
('000000001', N'ООО "Поставка"', N'', N'г.Пятигорск', N'+79198634592', 1, 1),
('000000004', N'ООО "Аква-сервис"', N'0000000000', N'г. Пятигорск', N'+79990000000', 0, 1),
('000000005', N'ООО "Бургер плюс"', N'1111111111', N'г. Пятигорск', N'+78880000000', 1, 0);

INSERT INTO dbo.Products (ProductCode, ProductName, Unit, SalePrice)
VALUES
(N'НФ-00000001', N'Бургер "Двойной позитив"', N'шт', 450),
(N'НФ-00000002', N'Бургер "Душевный"', N'шт', 370),
(N'НФ-00000003', N'Бургер "Полная дичь"', N'шт', 440),
(N'НФ-00000004', N'Морс клюквенный 0,5л.', N'шт', 70),
(N'НФ-00000005', N'Латте "Ваниль" 250г.', N'шт', 210),
(N'НФ-00000006', N'Сок апельсиновый 1л.', N'шт', 270);

INSERT INTO dbo.Materials (MaterialCode, MaterialName, Unit, Price)
VALUES
(N'НФ-00000009', N'Булочка', N'шт', 20),
(N'НФ-00000010', N'Фарш говяжий', N'кг', 450),
(N'НФ-00000011', N'Помидор', N'кг', 210),
(N'НФ-00000012', N'Сыр чеддер', N'кг', 780),
(N'НФ-00000013', N'Кетчуп', N'кг', 75),
(N'НФ-00000014', N'Закваска сметанная', N'шт', 45),
(N'НФ-00000015', N'Молоко нормализованное', N'л', 34);

INSERT INTO dbo.ProductMaterials (ProductId, MaterialId, ConsumptionRate)
SELECT p.ProductId, m.MaterialId, v.ConsumptionRate
FROM (VALUES
    (N'Бургер "Двойной позитив"', N'Булочка', CAST(2 AS DECIMAL(10,3))),
    (N'Бургер "Двойной позитив"', N'Фарш говяжий', CAST(0.4 AS DECIMAL(10,3))),
    (N'Бургер "Двойной позитив"', N'Помидор', CAST(0.06 AS DECIMAL(10,3))),
    (N'Бургер "Двойной позитив"', N'Сыр чеддер', CAST(0.02 AS DECIMAL(10,3))),
    (N'Бургер "Двойной позитив"', N'Кетчуп', CAST(0.04 AS DECIMAL(10,3)))
) v(ProductName, MaterialName, ConsumptionRate)
JOIN dbo.Products p ON p.ProductName = v.ProductName
JOIN dbo.Materials m ON m.MaterialName = v.MaterialName;

INSERT INTO dbo.Orders (OrderNumber, CustomerId, OrderDate)
SELECT N'2', CustomerId, '2025-06-06'
FROM dbo.Customers
WHERE CustomerName = N'ООО "Аква-сервис"';

INSERT INTO dbo.OrderItems (OrderId, ProductId, Quantity, Unit, SalePrice)
SELECT o.OrderId, p.ProductId, v.Quantity, v.Unit, v.SalePrice
FROM (VALUES
    (N'Бургер "Двойной позитив"', CAST(4 AS DECIMAL(10,3)), N'шт', CAST(440 AS DECIMAL(10,2))),
    (N'Бургер "Душевный"', CAST(2 AS DECIMAL(10,3)), N'шт', CAST(370 AS DECIMAL(10,2))),
    (N'Морс клюквенный 0,5л.', CAST(6 AS DECIMAL(10,3)), N'шт', CAST(70 AS DECIMAL(10,2)))
) v(ProductName, Quantity, Unit, SalePrice)
CROSS JOIN dbo.Orders o
JOIN dbo.Products p ON p.ProductName = v.ProductName
WHERE o.OrderNumber = N'2';

INSERT INTO dbo.Production (ProductionNumber, ProductId, Quantity, Unit, ProductionDate)
SELECT N'1', ProductId, 1, N'шт', '2025-06-09'
FROM dbo.Products
WHERE ProductName = N'Бургер "Двойной позитив"';

INSERT INTO dbo.Users (Login, Password, Role, IsBlocked, FailedAttempts)
VALUES
(N'admin', N'123', N'Администратор', 0, 0),
(N'user', N'123', N'Пользователь', 0, 0);
GO

USE BurgerPlusExamDB;
GO

-- Модуль 3. Полная стоимость заказа по материалам:
-- количество продукции в заказе * норма расхода материала * цена материала.

SELECT
    o.OrderId,
    o.OrderNumber,
    c.CustomerName,
    SUM(oi.Quantity * pm.ConsumptionRate * m.Price) AS TotalMaterialCost
FROM dbo.Orders o
JOIN dbo.Customers c ON c.CustomerId = o.CustomerId
JOIN dbo.OrderItems oi ON oi.OrderId = o.OrderId
JOIN dbo.Products p ON p.ProductId = oi.ProductId
JOIN dbo.ProductMaterials pm ON pm.ProductId = p.ProductId
JOIN dbo.Materials m ON m.MaterialId = pm.MaterialId
WHERE o.OrderNumber = N'2'
GROUP BY o.OrderId, o.OrderNumber, c.CustomerName;
GO

-- Подробная расшифровка:
SELECT
    o.OrderNumber,
    c.CustomerName,
    p.ProductName,
    oi.Quantity AS ProductQuantity,
    m.MaterialName,
    pm.ConsumptionRate,
    m.Price AS MaterialPrice,
    oi.Quantity * pm.ConsumptionRate * m.Price AS MaterialCost
FROM dbo.Orders o
JOIN dbo.Customers c ON c.CustomerId = o.CustomerId
JOIN dbo.OrderItems oi ON oi.OrderId = o.OrderId
JOIN dbo.Products p ON p.ProductId = oi.ProductId
JOIN dbo.ProductMaterials pm ON pm.ProductId = p.ProductId
JOIN dbo.Materials m ON m.MaterialId = pm.MaterialId
WHERE o.OrderNumber = N'2'
ORDER BY p.ProductName, m.MaterialName;
GO
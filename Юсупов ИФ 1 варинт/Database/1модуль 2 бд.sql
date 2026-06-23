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
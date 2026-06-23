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
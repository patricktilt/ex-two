USE BurgerPlusExamDB;
GO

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
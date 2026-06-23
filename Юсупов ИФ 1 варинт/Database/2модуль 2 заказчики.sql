USE BurgerPlusExamDB;
GO

IF NOT EXISTS (SELECT 1 FROM sys.configurations WHERE name = 'Ad Hoc Distributed Queries' AND value_in_use = 1)
BEGIN
    EXEC sp_configure 'show advanced options', 1;
    RECONFIGURE;
    EXEC sp_configure 'Ad Hoc Distributed Queries', 1;
    RECONFIGURE;
END
GO

DECLARE @json NVARCHAR(MAX);

SELECT @json = BulkColumn
FROM OPENROWSET 
(
    BULK 'C:\Temp\customers.json',
    SINGLE_CLOB
) AS JsonFile;

INSERT INTO dbo.Customers
(
    CustomerCode,
    CustomerName,
    INN,
    Address,
    Phone,
    IsSalesman,
    IsBuyer
)
SELECT
    j.id,
    j.name,
    j.inn,
    j.addres,
    j.phone,
    j.salesman,
    j.buyer
FROM OPENJSON(@json)
WITH
(
    id NVARCHAR(20) '$.id',
    name NVARCHAR(150) '$.name',
    inn NVARCHAR(20) '$.inn',
    addres NVARCHAR(250) '$.addres',
    phone NVARCHAR(30) '$.phone',
    salesman BIT '$.salesman',
    buyer BIT '$.buyer'
) j
WHERE NOT EXISTS
(
    SELECT 1
    FROM dbo.Customers c
    WHERE c.CustomerCode = j.id
);

SELECT * FROM dbo.Customers;
GO
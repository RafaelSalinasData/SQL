select p.Name,p.ProductID
from Production.Product p
where p.ProductID 
in(select ProductID
from Sales.SalesOrderDetail)
order by p.name asc;



SELECT e.BusinessEntityID,p.FirstName + ' ' + p.LastName AS [Nombre del Empleado],d.Name AS [Nombre del Departamento]
FROM HumanResources.Employee e
INNER JOIN Person.Person p ON e.BusinessEntityID = p.BusinessEntityID
INNER JOIN HumanResources.EmployeeDepartmentHistory edh ON e.BusinessEntityID = edh.BusinessEntityID
INNER JOIN HumanResources.Department d ON edh.DepartmentID = d.DepartmentID
WHERE edh.EndDate IS NULL;



WITH EmpleadosActuales AS (SELECT edh.BusinessEntityID,edh.DepartmentID
FROM HumanResources.EmployeeDepartmentHistory edh
WHERE edh.EndDate IS NULL)
SELECT e.BusinessEntityID, p.FirstName + ' ' + p.LastName AS [Nombre del Empleado], d.Name AS [Nombre del Departamento]
FROM EmpleadosActuales ea
INNER JOIN HumanResources.Employee e ON ea.BusinessEntityID = e.BusinessEntityID
INNER JOIN Person.Person p ON e.BusinessEntityID = p.BusinessEntityID
INNER JOIN HumanResources.Department d ON ea.DepartmentID = d.DepartmentID;



CREATE TABLE #ProductosOrdenados (ProductID INT,Name NVARCHAR(100));

INSERT INTO #ProductosOrdenados (ProductID, Name)
SELECT p.ProductID, p.Name
FROM Production.Product p
WHERE p.ProductID IN (
SELECT DISTINCT ProductID
FROM Sales.SalesOrderDetail);

INSERT INTO #ProductosOrdenados (ProductID, Name)
SELECT p.ProductID, p.Name
FROM Production.Product p
WHERE p.ProductID IN (
SELECT DISTINCT ProductID
FROM Sales.SalesOrderDetail);



SELECT SalesOrderID, PurchaseOrderNumber
FROM Sales.SalesOrderHeader
WHERE 
YEAR(OrderDate) = 2011;



SELECT 
RIGHT(CAST(SalesOrderID AS VARCHAR), LEN(CAST(SalesOrderID AS VARCHAR)) - 2) AS NewSalesOrderNumber,
RIGHT(PurchaseOrderNumber, LEN(PurchaseOrderNumber) - 2) AS NewPurchaseOrderNumber
FROM Sales.SalesOrderHeader
WHERE PurchaseOrderNumber IS NOT NULL;





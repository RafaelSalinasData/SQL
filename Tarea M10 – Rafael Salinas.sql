select*
from sales.SalesOrderDetail

SELECT ProductID,COUNT(*)AS TotalQuantity,sum(LineTotal)AS TotalSales
FROM SALES.SalesOrderDetail
GROUP BY ProductID



SELECT ProductID,COUNT(*)AS TotalQuantity
FROM SALES.SalesOrderDetail
GROUP BY ProductID
HAVING sum(LineTotal)>50
order by 2 desc



SELECT SalesOrderID,ProductID,LineTotal,sum(LineTotal)over(partition by salesorderid) AS TotalOrderValue
FROM SALES.SalesOrderDetail
order by 4 desc



select SalesOrderID,SalesOrderDetailID,ProductID,LineTotal,
row_number()over(partition by productid order by salesorderid asc) as rownum
from Sales.SalesOrderDetail



select SalesOrderID,ProductID,LineTotal,
rank()over(partition by productid order by salesorderid asc) as ranknum
from Sales.SalesOrderDetail



select SalesOrderID,SalesOrderDetailID,ProductID,LineTotal,
dense_rank()over(partition by productid order by salesorderid asc) as dense_ranknum
from Sales.SalesOrderDetail


SELECT ProductID,COUNT(*)AS Totalsales
FROM SALES.SalesOrderDetail
GROUP BY ProductID
HAVING sum(LineTotal)>5000
order by 2 desc
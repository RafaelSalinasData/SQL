select FirstName, LastName, JobTitle
from HumanResources.Employee
inner join Person.Person
on FirstName = LastName



select CustomerID, FirstName, LastName
from Sales.Customer
left outer join person.Person
on CustomerID=CustomerID



select CustomerID,
SalesOrderID
from Sales.SalesOrderHeader
right outer join Sales.Customer
on CustomerID = CustomerID



select Name,
Comments
from Production.Product
full outer join Production.ProductReview
on Name=Name



select ProductNumber, ProductCategoryID
from production.product
cross join Production.ProductCategory



select Name
from Production.Product
union
select Name
from Production.ProductModel



select Name
from Production.Product
union all
select Name
from Production.ProductModel


select BusinessEntityID, 
JobTitle,
case
when JobTitle = 'manager' then 'manager'
else 'not manage'
end as jobcategory
from HumanResources.Employee



select
coalesce(jobtitle, (not title))
isnull(jobtitle, (not title))
from HumanResources.Employee




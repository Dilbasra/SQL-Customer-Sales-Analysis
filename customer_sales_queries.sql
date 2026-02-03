--a. Get all the details from the person table including email ID, phone number and phone number type
SELECT 
    p.*,
    e.EmailAddress,
    ph.PhoneNumber,
    pt.Name AS PhoneNumberType
FROM 
    [Person].[Person] p
JOIN 
    [Person].[EmailAddress] e 
    ON p.BusinessEntityID = e.BusinessEntityID
JOIN 
    [Person].[PersonPhone] ph 
    ON p.BusinessEntityID = ph.BusinessEntityID
JOIN 
    [Person].[PhoneNumberType] pt 
    ON ph.PhoneNumberTypeID = pt.PhoneNumberTypeID;

--b. Get the details of the sales header order made in May 2011
select * from [sales].[SalesOrderHeader]
where month(orderdate)=5 and year (orderdate)=2011;


--c. Get the details of the sales details order made in the month of May 2011
select * from [sales].[SalesOrderDetail] 
join sales.SalesOrderHeader
on sales.SalesOrderDetail.SalesOrderID = sales.SalesOrderHeader.SalesOrderID
where month(orderdate)=5 and year (orderdate)=2011;

--d. Get the total sales made in May 2011
select  sum(TotalDue) as sum_of_totalsales from sales.SalesOrderHeader where month(orderdate)=5 and year (orderdate)=2011;

--e. Get the total sales made in the year 2011 by month order by increasing sales
SELECT  
    SUM(TotalDue) AS Sum_of_TotalSales, 
    MONTH(OrderDate) AS OrderMonth
FROM 
    Sales.SalesOrderHeader
WHERE 
    YEAR(OrderDate) = 2011
GROUP BY 
    MONTH(OrderDate)
ORDER BY 
    Sum_of_TotalSales;




--f. Get the total sales made to the customer with FirstName='Gustavo'and  LastName ='Achong'SELECT 
    SUM(soh.TotalDue) AS TotalSales
FROM 
    Person.Person p
INNER JOIN 
    Sales.Customer c ON p.BusinessEntityID = c.PersonID
INNER JOIN 
    Sales.SalesOrderHeader soh ON c.CustomerID = soh.CustomerID
WHERE 
    p.FirstName = 'Gustavo' 
    AND p.LastName = 'Achong';

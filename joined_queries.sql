select i.invoiceId,i.InvoiceDate,c.customerId,c.FirstName,c.LastName,c.Country,i.Total from Invoice i inner join Customer c on i.CustomerId=c.CustomerId;
SELECT c.CustomerId,c.FirstName,c.LastName FROM Customer c LEFT JOIN Invoice i ON c.CustomerId = i.CustomerId WHERE i.InvoiceId IS NULL;
 
SELECT t.Name AS Product_Name,SUM(il.UnitPrice * il.Quantity) AS Total_Revenue FROM InvoiceLine il INNER JOIN Track t ON il.TrackId = t.TrackId GROUP BY t.Name ORDER BY Total_Revenue DESC;
SELECT g.Name AS Category,SUM(il.UnitPrice * il.Quantity) AS Category_Revenue FROM InvoiceLine il INNER JOIN Track t ON il.TrackId = t.TrackId INNER JOIN Genre g ON t.GenreId = g.GenreId GROUP BY g.Name ORDER BY Category_Revenue DESC;
SELECT c.FirstName,c.LastName,i.InvoiceDate,i.Total FROM Invoice i INNER JOIN Customer c ON i.CustomerId = c.CustomerId WHERE c.Country = 'USA'AND i.InvoiceDate BETWEEN '2009-01-01' AND '2013-12-31';
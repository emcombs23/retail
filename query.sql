select * 
from online_retail
limit 10;

select (Quantity*UnitPrice) as TotalPrice
from online_retail
limit 10;


SELECT 
	DATE(InvoiceDate) AS SaleDate, 
	SUM(Quantity) AS ItemsSold,
	SUM(SUM(Quantity)) OVER (ORDER BY DATE(InvoiceDate)) AS RunningTotal
FROM online_retail
GROUP BY SaleDate
ORDER BY SaleDate;


SELECT SaleDate, ItemsSold,
    SUM(ItemsSold) OVER (ORDER BY SaleDate) AS RunningTotal
FROM (
    SELECT DATE(InvoiceDate) AS SaleDate, SUM(Quantity) AS ItemsSold
    FROM online_retail
    GROUP BY SaleDate
) AS DailySales
ORDER BY SaleDate;

SELECT DATE(InvoiceDate) AS SaleDate, SUM(Quantity) AS ItemsSold
FROM online_retail
GROUP BY SaleDate
ORDER BY SaleDate;

SELECT SaleDate, TotalPrice,
    SUM(TotalPrice) OVER (ORDER BY SaleDate) AS RunningTotal
FROM (  
    SELECT DATE(InvoiceDate) AS SaleDate, SUM(Quantity*UnitPrice) as TotalPrice
    FROM online_retail
    GROUP BY SaleDate
) AS DailyTotals
ORDER BY SaleDate;

SELECT SUM(Quantity) AS ItemsSold, Country
FROM online_retail
GROUP BY Country
ORDER BY ItemsSold DESC
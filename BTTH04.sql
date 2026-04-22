CREATE DATABASE BTTH03;
USE BTTH03;

SELECT CustomerId
FROM Orders
WHERE CustomerId IS NOT NULL;

SELECT * 
FROM (
    SELECT CustomerId, SUM(TotalAmount) AS TotalAmount
    FROM Orders
    WHERE CustomerId IS NOT NULL
    GROUP BY CustomerId
) AS OrderSummary;

SELECT c.Name, o.TotalAmount
FROM Customers AS c
INNER JOIN Orders AS o 
ON c.ID = o.CustomerId;

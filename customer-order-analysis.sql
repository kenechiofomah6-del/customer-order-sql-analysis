SELECT * FROM [dbo].[Customers]
SELECT * FROM [dbo].[OrderDetails]
SELECT * FROM [dbo].[Orders]

--Q1:Show the customer name, country, product and price --

--FullName-------------Customers------C
--Country--------------Customers------C
--ProductName----------OrderDetails---OD
--Price----------------OrderDetails---OD

SELECT C.FullName, C.Country, OD.ProductName, OD.Price
FROM Customers C
JOIN OrderDetails OD
ON C.CustomerID = OD.OrderDetailID;

--Q2: Show all customer details with their order status--

--CustomerID-----Customers----C
--FullName-------Customers----C
--Email----------Customers----C
--Country--------Customers----C
--Status---------Orders-------O

SELECT C.CustomerID, C.FullName, C.Email, C.Country, O.[Status]
FROM Customers C
JOIN Orders O 
ON C.CustomerID = O.OrderID
WHERE [Status] = 'Completed';

--Q3. Show all customers's details with their product, price, and their order status


--CustomerID-----Customers----C
--FullName-------Customers----C
--Email----------Customers----C
--Country--------Customers----C
--ProductName--------OrderDetails--OD
--Price----------OrderDetails---OD
--Status---------Orders-------O

SELECT C.CustomerID, C.FullName, C.Email, C.Country, OD.ProductName, OD.Price, O.[Status]
FROM Customers C
JOIN OrderDetails OD
ON C.CustomerID = OD.OrderDetailID
JOIN Orders O
ON OD.OrderID = O.OrderID;


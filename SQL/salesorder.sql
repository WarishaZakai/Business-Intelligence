Use salesorder;

SELECT EmpFirstName, EmpLastName, EmpStreetAddress, EmpCity, EmpState
FROM Employees;

SELECT *
FROM Employees;

SELECT ProductName, RetailPrice
FROM Products;

SELECT CustState
FROM Customers;

SELECT ProductName, RetailPrice, QuantityOnHand, Convert(Replace(RetailPrice, ",", ""), Decimal(15,2)) * QuantityOnHand AS ValueOfInventory
FROM Products;

SELECT OrderNumber, OrderDate, ShipDate, DateDiff(str_to_date(ShipDate, "%d/%m/%y"), str_to_date(OrderDate, "%d/%m/%y")) AS DaysLapsed
FROM Orders;

SELECT ProductNumber, WholesalePrice, convert(Replace(WholesalePrice, ",", ""), Decimal(15,2)) * 0.95 As NewWholesalePrice
FROM product_vendors;

SELECT OrderNumber, ShipDate
FROM Orders
WHERE STR_TO_DATE (ShipDate, "%d/%m/%Y") > "2018-01-01";

SELECT OrderNumber, ShipDate, OrderDate
FROM Orders
WHERE STR_TO_DATE (ShipDate, "%d/%m/%Y") < STR_TO_DATE (OrderDate, "%d/%m/%Y");

SELECT OrderNumber, ShipDate, OrderDate
FROM Orders
WHERE STR_TO_DATE (ShipDate, "%d/%m/%Y")  BETWEEN "2017-12-01" AND "2017-12-31";

SELECT *
FROM Customers
WHERE CustStreetAddress Like "%Kingman%";

SELECT *
FROM Orders
WHERE STR_TO_DATE (ShipDate, "%d/%m/%Y") In ("2018-01-01", "2018-02-18", "2018-03-15");

SELECT *
FROM Vendors
WHERE VendEMailAddress Is Null;

SELECT Products.ProductNumber, Products.ProductName, Products.CategoryID, Categories.CategoryDescription
FROM Products INNER JOIN Categories ON Products.CategoryID = Categories.CategoryID ;

SELECT Customers.CustomerID, Customers.CustFirstName, Customers.CustLastName, Orders.OrderNumber, Order_Details.ProductNumber, Products.ProductName
FROM Customers INNER JOIN Orders ON Customers.CustomerID = Orders.CustomerID
			   INNER JOIN Order_Details ON Orders.OrderNumber = Order_Details.OrderNumber
			   INNER JOIN Products ON Products.ProductNumber = Order_Details.ProductNumber
WHERE Products.ProductName LIKE "%Helmet%" ;

SELECT Products.ProductNumber,Products.ProductName, Order_Details.ProductNumber
FROM Products LEFT JOIN Order_Details ON Products.ProductNumber = Order_Details.ProductNumber
WHERE Order_Details.OrderNumber IS Null;

SELECT Concat(Customers.CustFirstName, " ", Customers.CustLastName) AS Party, Customers.CustStreetAddress, "Customer" AS Class
FROM Customers
UNION
SELECT Vendors.VendName, Vendors.VendStreetAddress, "Vendors" AS Class
FROM Vendors;
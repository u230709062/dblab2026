use company;
#1) Shows the customer locations.

create view view_customer_locations as
select CustomerName, Country from Customers;
select * from view_customer_locations;

#2) Total quantity ordered for each product.

create view view_product_sales as
select P.ProductName,
	sum(OD.Quantity) as TotalQuantity
from OrderDetails OD
join Products P on OD.ProductId = P.ProductId
group by P.ProductName;

select * from view_product_sales
WHERE TotalQuantity < 159;

#) Countries With the Most Customers.

create view view_customer_country_count as
select 
	Country,
    COUNT(*) AS TotalCustomers
from customers
group by country
order by TotalCustomers DESC;

SELECT * from view_customer_country_count; 

#4) Orders with Shipper Information.

CREATE VIEW view_order_shipper AS
SELECT
    O.OrderId,
    O.OrderDate,
    C.CustomerName,
    S.ShipperName
FROM Orders O
JOIN Shippers S ON O.ShipperId = S.ShipperId 
JOIN Customers C ON O.CustomerId = C.CustomerId;

select ShipperName, count(*) AS OrderCount
From view_order_shipper
group by ShipperName
Order by OrderCount DESC;

SELECT * FROM view_order_shipper;


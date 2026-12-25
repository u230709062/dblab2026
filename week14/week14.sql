-- INSERT

-- Q1. Insert a new category called 'Electronics'.
Insert into categories (CategoryName, Description)
Values('Electronics', 'Electronic Devices');

Select * from Categories;

-- Q2. Insert a new supplier named 'Tech Supplies' from Germany.
Insert into suppliers (SupplierID, SupplierName, ContactName, Address, City, PostalCode, Country, Phone)
Values(31, 'Tech Supplies', "null", "null", "null", "null", 'Germany', "null");

Select * From Suppliers Where SupplierID = 31;


-- Q3. Insert a new order for customer Alfreds Futterkiste handled by employee 1.

Insert into orders (OrderID, CustomerID, EmployeeID, OrderDate, ShipperID)
Values(10445, 
	(Select CustomerID from Customers Where CustomerName = 'Alfreds Futterkiste'), 1, Curdate(), 3);
    
Select * from Orders Where OrderID = 10445;
    
    
-- UPDATE

-- Q4. Update the country of customer 'Around the Horn' to 'Sweden'.

Update customers
Set Country = 'Sweden', City = 'Stockholm'
Where CustomerName = 'Around the Horn' and CustomerID = 4;

Select CustomerID, CustomerName, City, Country
From customers where CustomerID = 4;


-- Q5. Increase the price of all products in the Dairy Products category by 100%.

Update Products
Set Price = Price * 2
Where CategoryID = 
	(Select CategoryID from Categories Where CategoryName = 'Dairy Products');

Select ProductID, ProductName, Price from Products where CategoryID = 4;



-- DELETE

-- Q6. Delete the category 'Electronics'.
Set SQL_SAFE_UPDATES = 0;
Delete from Categories
Where CategoryName = 'Electronics';


-- Q7. Delete orders for CustomerID = 69.

Select CustomerID, CustomerName, City, Country
FROM customers Where CustomerID = 69;

Select o.OrderID, o.OrderDate, Count(od.OrderDetailID) as DetailRows
From Orders o
Join OrderDetails od On od.OrderID = o.OrderID
Where o.CustomerID = 69
group by o.OrderID , o.OrderDate;

Delete od from orderdetails od
Join Orders o on od.OrderID = o.OrderID
Where o.CustomerID = 69;

Delete from Orders where CustomerID = 69;

Delete from Customers where CustomerID = 69;
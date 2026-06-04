SELECT
*
FROM
suppliers;

/* 1- Add a new supplier */

INSERT INTO suppliers (CompanyName, ContactName, ContactTitle, Address, City, Region, PostalCode, Country, Phone, Fax, HomePage)
VALUES ('FoodCompany', 'Carlos Coss', 'CEO', '123 main street', 'Dallas', 'Texas', 050505, 'USA', '(123) 456-7890', '(098) 765-1234', '#noidea');

/* 2- Add a new product provided by that supplier*/

INSERT INTO products (ProductName, SupplierID, CategoryID, QuantityPerUnit, UnitPrice, UnitsInStock, UnitsOnOrder, ReorderLevel, Discontinued)
VALUES ('food', 30, 7, '20 boxes', 20.000, 40, 10, 13, 0);




/* 3- List all products and their suppliers */
SELECT ProductName, SupplierID
FROM
products;

/* 4- Raise the price of your new product by 15%. */

UPDATE products 
SET UnitPrice = (UnitPrice * 1.15)
WHERE ProductID = 78;

/* 5- List the products and prices of all products from that supplier. */

SELECT *
FROM products
WHERE SupplierID = 30;

SELECT *
FROM products;

/* 6- Delete the new product. */
DELETE FROM products
WHERE ProductID = 80;

/* 7- Delete the new supplier */

SELECT *
FROM suppliers;

DELETE FROM suppliers
WHERE SupplierID = 31;
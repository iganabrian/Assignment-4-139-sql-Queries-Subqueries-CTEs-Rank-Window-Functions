		-- CREATE schema assignment
CREATE SCHEMA assignment;

-- CREATE Customers table in the assignment schema
CREATE TABLE assignment.customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    phone_number VARCHAR(50),
    registration_date DATE,
    membership_status VARCHAR(10)
);
-- CREATE Products table in the assignment schema
CREATE TABLE assignment.products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10, 2),
    supplier VARCHAR(100),
    stock_quantity INT
);
-- CREATE Sales table in the assignment schema
CREATE TABLE assignment.sales (
    sale_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity_sold INT,
    sale_date DATE,
    total_amount DECIMAL(10, 2),
    FOREIGN KEY (customer_id) REFERENCES assignment.customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES assignment.products(product_id)
);

-- CREATE Inventory table in the assignment schema
CREATE TABLE assignment.inventory (
    product_id INT PRIMARY KEY,
    stock_quantity INT,
    FOREIGN KEY (product_id) REFERENCES assignment.products(product_id)
);

-- Inserting data into assignment.Customers table
INSERT INTO assignment.Customers 
(customer_id, first_name, last_name, email, phone_number, registration_date, membership_status) 
VALUES
(1, 'Karen', 'Molina', 'gonzalezkimberly@glass.com', '(728)697-1206', '2020-08-27', 'Bronze'),
(2, 'Elizabeth', 'Archer', 'tramirez@gmail.com', '778.104.6553', '2023-08-28', 'Silver'),
(3, 'Roberta', 'Massey', 'davislori@gmail.com', '+1-365-606-7458x399', '2024-06-12', 'Bronze'),
(4, 'Jacob', 'Adams', 'andrew72@hotmail.com', '246-459-1425x462', '2023-02-10', 'Gold'),
(5, 'Cynthia', 'Lowery', 'suarezkiara@ramsey.com', '001-279-688-8177x4015', '2020-11-13', 'Silver'),
(6, 'Emily', 'King', 'igoodwin@howard.com', '(931)575-5422x5900', '2021-05-01', 'Silver'),
(7, 'Linda', 'Larsen', 'pware@yahoo.com', '289-050-2028x7673', '2021-08-20', 'Silver'),
(8, 'Angela', 'Hanson', 'zanderson@gmail.com', '+1-403-917-3585', '2023-03-17', 'Bronze'),
(9, 'Whitney', 'Wilson', 'norma70@yahoo.com', '001-594-317-6656', '2024-01-27', 'Bronze'),
(10, 'Angela', 'Atkins', 'burnsjorge@medina.org', '344.217.5788', '2025-02-05', 'Silver'),
(11, 'Gary', 'Lucero', 'ssnyder@hotmail.com', '001-842-595-7853', '2024-10-08', 'Silver'),
(12, 'Matthew', 'Romero', 'jennifer22@gmail.com', '556.328.91896', '2022-04-07', 'Bronze'),
(13, 'Ronald', 'Thompson', 'hramos@hayes.biz', '298-487-2483', '2023-07-31', 'Bronze'),
(14, 'Suzanne', 'Anderson', 'michaelcole@ruiz-ware.com', '+1-018-029-7257', '2023-11-02', 'Bronze'),
(15, 'Mary', 'Kelly', 'matthewmurphy@gmail.com', '(845)934-9x286', '2021-01-20', 'Bronze'),
(16, 'John', 'George', 'burnettlauren@gmail.com', '+1-708-200-4286', '2022-05-17', 'Bronze'),
(17, 'James', 'Rodriguez', 'brownbrian@blair-sanford.com', '8826047658', '2022-11-25', 'Gold'),
(18, 'Steven', 'Burnett', 'zblackburn@yahoo.com', '(055)912-6726x1246', '2020-01-28', 'Gold'),
(19, 'Jonathan', 'White', 'millsseth@choi-kelly.org', '755-979-1934x772', '2022-02-06', 'Bronze'),
(20, 'Christopher', 'Santiago', 'heidimaddox@hotmail.com', '118-589-6973x058', '2021-10-16', 'Silver'),
(21, 'John', 'Diaz', 'gsmith@hotmail.com', '369.915.4337', '2022-09-17', 'Gold'),
(22, 'Curtis', 'Rose', 'ryanmartinez@moore.com', '(921)461-2128', '2021-12-14', 'Bronze'),
(23, 'Charles', 'Hughes', 'jonesangela@frank-lynn.com', '(152)603-5387x8994', '2024-07-29', 'Silver'),
(24, 'Sarah', 'Cooke', 'whitedennis@tucker.org', '(641)830-6756x56741', '2024-12-15', 'Bronze'),
(25, 'Luis', 'Harrison', 'melvin70@gmail.com', '516.509.9493', '2021-08-19', 'Silver'),
(26, 'Annette', 'Greene', 'aaron68@hall.com', '(733)734-1847x1078', '2025-04-12', 'Bronze'),
(27, 'Melissa', 'Jacobson', 'becklarry@gmail.com', '562-245-7784x4729', '2023-04-28', 'Bronze'),
(28, 'Julie', 'Gardner', 'adamsrodney@hall.com', '+1-014-029-3206x188', '2024-03-31', 'Gold'),
(29, 'Margaret', 'Taylor', 'lfuller@hotmail.com', '(299)340-8900x297', '2021-09-06', 'Bronze'),
(30, 'Erika', 'Mckee', 'wsmith@gmail.com', '(160)040-7321', '2021-05-25', 'Silver'),
(31, 'Donna', 'Whitney', 'justinnicholson@gmail.com', '7086491657', '2022-08-07', 'Gold'),
(32, 'Kristina', 'Wade', 'ashley30@richards-young.com', '603-604-2831x303', '2024-03-16', 'Silver'),
(33, 'Joshua', 'Green', 'ihartman@yahoo.com', '988-232-8285x00933', '2024-05-14', 'Silver'),
(34, 'John', 'Leblanc', 'herickson@green.info', '229.016.2527x20209', '2022-12-24', 'Silver'),
(35, 'Nicholas', 'Campbell', 'ghernandez@hotmail.com', '(982)215-6626', '2022-06-06', 'Gold'),
(36, 'Christopher', 'Hicks', 'ryan48@gmail.com', '884.881.7758', '2021-04-03', 'Silver'),
(37, 'Craig', 'Miller', 'scampbell@johnson.net', '390-328-7286x021', '2024-04-30', 'Silver'),
(38, 'Jennifer', 'Bailey', 'dwright@hotmail.com', '001-992-011-9250', '2022-09-07', 'Silver'),
(39, 'Emma', 'Davis', 'lisalester@hotmail.com', '911.706.3025', '2021-06-04', 'Gold'),
(40, 'Michael', 'Wilson', 'lmerritt@wallace-wang.com', '462.021.3233', '2025-01-14', 'Bronze'),
(41, 'Sarah', 'Church', 'deniseramos@gmail.com', '(840)285-3653x61868', '2021-03-14', 'Silver'),
(42, 'Carolyn', 'Stevenson', 'george62@garrison.net', '040.179.1155', '2024-07-26', 'Silver'),
(43, 'Sarah', 'Cole', 'amandamartin@hotmail.com', '481-651-5206x4800', '2024-07-27', 'Silver'),
(44, 'Jeremiah', 'Lozano', 'bethany38@lopez.net', '846-327-7426', '2023-01-02', 'Bronze'),
(45, 'Leslie', 'Boyd', 'cartermorgan@scott-franco.com', '+1-583-786-3525', '2022-10-22', 'Silver'),
(46, 'Carrie', 'Anderson', 'stevenlivingston@yahoo.com', '+1-086-709-5530x6149', '2024-08-23', 'Gold'),
(47, 'Jared', 'Davis', 'mooretodd@cook.com', '001-069-544-8807x2397', '2022-08-29', 'Bronze'),
(48, 'James', 'Soto', 'patriciaburns@yahoo.com', '129.857.8193x421', '2023-01-27', 'Gold'),
(49, 'Cody', 'Kline', 'bradfordleslie@hotmail.com', '+1-710-706-3703x7998', '2022-06-28', 'Bronze'),
(50, 'Jennifer', 'Perkins', 'austinowens@hill.info', '762.009.1882', '2020-10-19', 'Silver');

select * from assignment.customers;

-- Inserting data into assignment.Products table
INSERT INTO assignment.Products 
(product_id, product_name, category, price, supplier, stock_quantity) 
VALUES
(1, 'Laptop', 'Electronics', 999.99, 'Dell', 50),
(2, 'Smartphone', 'Electronics', 799.99, 'Samsung', 150),
(3, 'Washing Machine', 'Appliances', 499.99, 'LG', 30),
(4, 'Headphones', 'Accessories', 199.99, 'Sony', 100),
(5, 'Refrigerator', 'Appliances', 1200.00, 'Whirlpool', 40),
(6, 'Smart TV', 'Electronics', 1500.00, 'Samsung', 20),
(7, 'Microwave', 'Appliances', 180.00, 'Panasonic', 75),
(8, 'Blender', 'Appliances', 50.00, 'Ninja', 200),
(9, 'Gaming Console', 'Electronics', 350.00, 'Sony', 60),
(10, 'Wireless Mouse', 'Accessories', 25.00, 'Logitech', 300),
(11, 'Keyboard', 'Accessories', 49.99, 'Logitech', 250),
(12, 'Monitor', 'Electronics', 250.00, 'Acer', 120),
(13, 'External Hard Drive', 'Electronics', 80.00, 'Seagate', 90),
(14, 'Tablet', 'Electronics', 400.00, 'Apple', 70),
(15, 'Smartwatch', 'Electronics', 199.99, 'Apple', 120);

select * from assignment.products;

-- Inserting data into assignment.Sales table
INSERT INTO assignment.Sales 
(sale_id, customer_id, product_id, quantity_sold, sale_date, total_amount) 
VALUES
(1, 1, 1, 1, '2023-07-15', 999.99),
(2, 2, 2, 2, '2023-08-20', 1599.98),
(3, 3, 3, 1, '2023-09-10', 499.99),
(4, 4, 4, 3, '2023-07-25', 599.97),
(5, 5, 5, 1, '2023-06-18', 1200.00),
(6, 6, 6, 1, '2023-10-05', 1500.00),
(7, 7, 7, 1, '2023-08-01', 180.00),
(8, 8, 8, 2, '2023-09-02', 100.00),
(9, 9, 9, 1, '2023-10-10', 350.00),
(10, 10, 10, 3, '2023-11-12', 75.00),
(11, 11, 11, 2, '2023-12-01', 100.00),
(12, 12, 12, 1, '2023-12-07', 250.00),
(13, 13, 13, 1, '2024-01-15', 80.00),
(14, 14, 14, 1, '2024-02-05', 400.00),
(15, 15, 15, 1, '2024-01-05', 199.99);

-- Inserting data into assignment.Inventory table
INSERT INTO assignment.inventory 
(product_id, stock_quantity) 
VALUES
(1, 50),
(2, 150),
(3, 30),
(4, 100),
(5, 40),
(6, 20),
(7, 75),
(8, 200),
(9, 60),
(10, 300),
(11, 250),
(12, 120),
(13, 90),
(14, 70),
(15, 120);

-- Select all data from assignment.Customers table
SELECT * FROM assignment.Customers;

-- Select all data from assignment.Products table
SELECT * FROM assignment.Products;

-- Select all data from assignment.Sales table
SELECT * FROM assignment.Sales;

-- Select all data from assignment.Inventory table
SELECT * FROM assignment.Inventory;

-- 1. Write a query to select all data from the `Customers` table.

SELECT *
FROM ASSIGNMENT.Customers;

-- 2. Write a query to select the total number of products from the `Products` table.

SELECT count(p.product_id )
FROM assignment.products p ;

-- 3. Write a query to select the product name and its price from the `Products` table where the price is greater than 500.
SELECT p.product_name, p.price 
FROM ASSIGNMENT.products p 

-- 4. Write a query to find the average price of all products from the `Products` table.
SELECT round(AVG(p.price ),2)
FROM ASSIGNMENT.products p; 

-- 5. Write a query to find the total sales amount across all records from the `Sales` table.
SELECT SUM(S.total_amount )
FROM ASSIGNMENT.sales s ;

-- 6. Write a query to select distinct membership statuses from the `Customers` table.
SELECT DISTINCT  c.membership_status 
FROM ASSIGNMENT.customers c;

-- 7. Write a query to concatenate first and last names of all customers and show the result as `full_name`.
SELECT concat(c.first_name ,' ', c.last_name ) AS full_name
FROM ASSIGNMENT.customers c;


-- 8. Write a query to find all products in the `Products` table where the category is 'Electronics'.
SELECT *
FROM ASSIGNMENT.products p
WHERE p.category = 'Electronics';

-- 9. Write a query to find the highest price from the `Products` table.
SELECT max(price)
FROM assignment.products p;

-- 10. Write a query to count the number of sales for each product from the `Sales` table.
SELECT p.product_id , p.product_name , s.quantity_sold 
FROM ASSIGNMENT.sales s
RIGHT JOIN ASSIGNMENT.products p 
ON p.product_id = s.product_id ;


-- 11. Write a query to find the total quantity sold for each product from the `Sales` table.
SELECT *
FROM ASSIGNMENT.sales s;

-- 12. Write a query to find the lowest price of products in the `Products` table.
SELECT MIN(p.price )
FROM ASSIGNMENT.products p;

-- 13. Write a query to find customers who have purchased products with a price greater than 1000.
SELECT concat(c.first_name ,' ', c.last_name ) AS full_name, p.product_name , p.price  
FROM ASSIGNMENT.customers c 
RIGHT JOIN ASSIGNMENT.sales s  
ON c.customer_id = s.customer_id 
RIGHT JOIN ASSIGNMENT.products p  
ON s.product_id = p.product_id
WHERE p.price > 1000;


-- 14. Write a query to join the `Sales` and `Products` tables on product_id, and Show product name and total sales amount per product

SELECT p.product_name ,
		(s.quantity_sold * p.price)  AS total_sales
FROM ASSIGNMENT.sales s 
RIGHT JOIN ASSIGNMENT.products p 
ON s.product_id = p.product_id ;

-- 15. Write a query to join the `Customers` and `Sales` tables and find the total amount spent by each customer.
SELECT concat(c.first_name , ' ', c.last_name ), 
		(s.quantity_sold ), s.total_amount 
FROM ASSIGNMENT.sales s
RIGHT JOIN ASSIGNMENT.customers c 
ON s.customer_id = s.customer_id ;

-- 16. Write a query to join the `Customers`, `Sales`, and `Products` tables, and show each customer's first and last name, product name, and quantity sold.
SELECT c.first_name , c.last_name , p.product_name, s.quantity_sold 
FROM ASSIGNMENT.sales s 
RIGHT JOIN ASSIGNMENT.customers c 
ON s.customer_id = c.customer_id 
RIGHT JOIN ASSIGNMENT.products p 
ON s.product_id = p.product_id;


-- 17. Write a query to perform a self-join on the `Customers` table and find all pairs of customers who have the same membership status.
SELECT c.first_name AS customer_name1, c2.first_name AS customer_name2, c.membership_status 
FROM ASSIGNMENT.customers c, ASSIGNMENT.customers c2
WHERE c.customer_id <> c2.customer_id 
AND c.membership_status = c2.membership_status 
ORDER BY c.membership_status ;

-- 18. Write a query to join the `Sales` and `Products` tables, and calculate the total number of sales for each product.
SELECT p.product_name , count(p.product_id ) AS total_no_of_sales
FROM ASSIGNMENT.sales s 
RIGHT JOIN ASSIGNMENT.products p 
ON s.product_id = s.product_id 
GROUP BY p.product_name ;

-- 19. Write a query to find the products in the `Products` table where the stock quantity is less than 10.
SELECT p.product_name , p.stock_quantity 
FROM ASSIGNMENT.products p 
WHERE p.stock_quantity < 10;

-- 20. Write a query to join the `Sales` table and the `Products` table, and find products with total sales quantity greater than 5.
SELECT p.product_name, s.quantity_sold 
FROM ASSIGNMENT.sales s 
RIGHT JOIN ASSIGNMENT.products p 
ON s.product_id = p.product_id 
WHERE s.quantity_sold > 5 ;

-- 21. Write a query to select customers who have purchased products that are either in the 'Electronics' or 'Appliances' category.
SELECT *
FROM ASSIGNMENT.customers c 
RIGHT JOIN ASSIGNMENT.sales s  
ON c.;

-- 22. Write a query to calculate the total sales amount per product and group the result by product name.
SELECT p.product_name , SUM(s.total_amount ) AS total_sales
FROM ASSIGNMENT.products p
RIGHT JOIN ASSIGNMENT.sales s 
ON p.product_id = s.product_id  
GROUP BY p.product_name;

-- 23. Write a query to join the `Sales` table with the `Customers` table and select customers who made a purchase in the year 2023.
SELECT concat(c.first_name , ' ', c.last_name ), s.sale_date 
FROM ASSIGNMENT.sales s 
RIGHT JOIN ASSIGNMENT.customers c  
ON s.customer_id  = c.customer_id 
WHERE s.sale_date BETWEEN '2023-01-01' AND '2023-12-31';

-- 24. Write a query to find the customers with the highest total sales in 2023.
SELECT concat(c.first_name , ' ', c.last_name ) AS full_name, s.sale_date ,MAX(s.total_amount) AS highest_sales
FROM ASSIGNMENT.sales s 
RIGHT JOIN ASSIGNMENT.customers c  
ON s.customer_id  = c.customer_id 
WHERE s.sale_date BETWEEN '2023-01-01' AND '2023-12-31'
GROUP BY full_name, s.sale_date  ;


-- 25. Write a query to join the `Products` and `Sales` tables and select the most expensive product sold.
SELECT MAX(p.price ) AS most_expensive
FROM ASSIGNMENT.sales s 
RIGHT JOIN ASSIGNMENT.products p 
ON s.product_id = p.product_id;

-- 26. Write a query to find the total number of customers who have purchased products worth more than 500.
SELECT concat(c.first_name , ' ', c.last_name ) AS full_name, s.total_amount
FROM ASSIGNMENT.sales s 
RIGHT JOIN ASSIGNMENT.customers c  
ON s.customer_id  = c.customer_id 
WHERE s.total_amount > 500
ORDER BY s.total_amount DESC ;

-- 27. Write a query to join the `Products`, `Sales`, and `Customers` tables and find the total number of sales made by customers who are in the 'Gold' membership tier.
SELECT concat(c.first_name , ' ', c.last_name ) AS full_name, c.membership_status , s.total_amount
FROM ASSIGNMENT.sales s 
RIGHT JOIN ASSIGNMENT.customers c  
ON s.customer_id  = c.customer_id 
RIGHT JOIN ASSIGNMENT.products p 
ON s.product_id = p.product_id 
WHERE c.membership_status = 'Gold';


-- 28. Write a query to join the `Products` and `Inventory` tables and find all products that have low stock (less than 10).
SELECT p.product_name , i.stock_quantity 
FROM ASSIGNMENT.products p 
RIGHT JOIN ASSIGNMENT.inventory i
ON p.product_id = i.product_id 
WHERE i.stock_quantity < 10;

-- 29. Write a query to find customers who have purchased more than 5 products and show the total quantity of products they have bought.
SELECT concat(c.first_name , ' ', c.last_name ) AS full_name, p.product_name ,s.quantity_sold  
FROM ASSIGNMENT.sales s 
RIGHT JOIN ASSIGNMENT.customers c  
ON s.customer_id  = c.customer_id 
RIGHT JOIN ASSIGNMENT.products p 
ON s.product_id = p.product_id 
WHERE s.quantity_sold >5 ;

-- 30. Write a query to find the average quantity sold per product.
SELECT p.product_name , AVG(s.quantity_sold ) AS avg_sold
FROM ASSIGNMENT.products p 
RIGHT JOIN ASSIGNMENT.sales s 
ON p.product_id = s.product_id
GROUP BY p.product_name ;

-- 31. Write a query to find the number of sales made in the month of December 2023.
SELECT count(s.sale_id )
FROM ASSIGNMENT.sales s 
WHERE s.sale_date BETWEEN '2023-01-01' AND '2023-12-31' ;

-- 32. Write a query to find the total amount spent by each customer in 2023 and list the customers in descending order.
SELECT concat(c.first_name , ' ', c.last_name ) AS full_name, s.total_amount, s.sale_date  
FROM ASSIGNMENT.customers c 
RIGHT JOIN ASSIGNMENT.sales s 
ON c.customer_id = s.customer_id 
WHERE s.sale_date BETWEEN '2023-01-01' AND '2023-12-31';

-- 33. Write a query to find all products that have been sold but have less than 5 units left in stock.
SELECT p.product_name , i.stock_quantity 
FROM ASSIGNMENT.sales s 
RIGHT JOIN ASSIGNMENT.products p 
ON s.product_id = p.product_id 
RIGHT JOIN ASSIGNMENT.inventory i 
ON p.product_id = i.product_id 
WHERE i.stock_quantity < 5 ;


-- 34. Write a query to find the total sales for each product and order the result by the highest sales.
SELECT p.product_name , s.total_amount 
FROM ASSIGNMENT.products p 
RIGHT JOIN ASSIGNMENT.sales s 
ON p.product_id = s.product_id 
ORDER BY s.total_amount DESC ;


-- 35. Write a query to find all customers who bought products within 7 days of their registration date.
SELECT concat(c.first_name , ' ', c.last_name ) AS full_name, s.sale_date , c.registration_date ,s.sale_date-c.registration_date  AS day
FROM ASSIGNMENT.customers c 
RIGHT JOIN ASSIGNMENT.sales s 
ON c.customer_id = s.customer_id
ORDER BY DAY DESC ;


-- 36. Write a query to join the `Sales` table with the `Products` table and filter the results by products priced between 100 and 500.
SELECT p.product_name , p.price 
FROM ASSIGNMENT.sales s 
RIGHT JOIN ASSIGNMENT.products p 
ON s.product_id = p.product_id 
WHERE p.price BETWEEN 100 AND 500;


-- 37. Write a query to find the most frequent customer who made purchases from the `Sales` table.
SELECT concat(c.first_name , ' ', c.last_name ) AS full_name, s.sale_id 
FROM ASSIGNMENT.customers c
RIGHT JOIN ASSIGNMENT.sales s 
ON s.customer_id = s.customer_id 
WHERE s.sale_id > 2;


-- 38. Write a query to find the total quantity of products sold per customer.
SELECT concat(c.first_name , ' ', c.last_name ) AS full_name ,
FROM ASSIGNMENT.customers c
RIGHT JOIN ASSIGNMENT.sales s 
ON s.customer_id = s.customer_id 
GROUP BY full_name ; 

-- 39. Write a query to find the products with the highest stock and lowest stock, and display them together in a single result set.
WITH extremes AS (
    SELECT 
        MAX(stock_quantity) AS max_stock,
        MIN(stock_quantity) AS min_stock
    FROM ASSIGNMENT.inventory
)
SELECT 
    CASE 
        WHEN i.stock_quantity = e.max_stock THEN 'Highest Stock'
        WHEN i.stock_quantity = e.min_stock THEN 'Lowest Stock'
    END AS stock_type,
    p.product_name,
    i.stock_quantity AS stock_level
FROM ASSIGNMENT.products p
JOIN ASSIGNMENT.inventory i ON p.product_id = i.product_id
CROSS JOIN extremes e
WHERE i.stock_quantity = e.max_stock 
   OR i.stock_quantity = e.min_stock
ORDER BY stock_type DESC, stock_level DESC;


-- 40. Write a query to find products whose names contain the word 'Phone' and their total sales.
SELECT *
FROM ASSIGNMENT.products p 
WHERE  p.product_name like '%phone%';

-- 41. Write a query to perform an `INNER JOIN` between `Customers` and `Sales`, then display the total sales amount and the product names for customers in the 'Gold' membership status.
SELECT p.product_name , s.total_amount, c.membership_status  
FROM ASSIGNMENT.customers c 
INNER JOIN ASSIGNMENT.sales s 
ON c.customer_id = s.customer_id
RIGHT  JOIN ASSIGNMENT.products p 
ON p.product_id = s.product_id 
WHERE c.membership_status ='Gold';


-- 42. Write a query to find the total sales of products by category.
SELECT s.total_amount , p.category 
FROM ASSIGNMENT.products p
RIGHT JOIN ASSIGNMENT.sales s  
ON p.product_id = s.product_id 
GROUP BY p.category , s.total_amount;  


-- 43. Write a query to join the `Products` table with the `Sales` table, and calculate the total sales for each product, grouped by month and year.
SELECT p.product_name, EXTRACT(MONTH FROM  S.sale_date  ) AS sales_month, EXTRACT(YEAR FROM S.sale_date) AS sales_year 
FROM ASSIGNMENT.products p 
RIGHT JOIN ASSIGNMENT.sales s 
ON p.product_id = s.product_id 
GROUP BY sales_month, sales_year, p.product_name;


-- 44. Write a query to join the `Sales` and `Inventory` tables and find products that have been sold but still have stock remaining.
SELECT p.product_name  ,s.product_id, 
	(i.stock_quantity -s.quantity_sold) AS available_stock
FROM ASSIGNMENT.sales s 
RIGHT JOIN ASSIGNMENT.inventory i
ON s.product_id = i.product_id 
RIGHT JOIN ASSIGNMENT.products p 
ON p.product_id = i.product_id ;


-- 45. Write a query to find the top 5 customers who have made the highest purchases.
SELECT concat(c.first_name , ' ', c.last_name ) AS full_name, s.total_amount 
FROM ASSIGNMENT.customers c
RIGHT JOIN ASSIGNMENT.sales s 
ON c.customer_id = s.customer_id 
ORDER BY s.total_amount DESC 
LIMIT 5;

-- 46. Write a query to calculate the total number of unique products sold in 2023.
SELECT count (DISTINCT s.product_id )
FROM ASSIGNMENT.sales s 
WHERE s.sale_date BETWEEN '2023-01-01' AND '2023-12-31';


-- 47. Write a query to find the products that have not been sold in the last 6 months.
SELECT p.product_name, MAX(s.sale_date ) AS last_sale_date
FROM ASSIGNMENT.products p 
RIGHT JOIN ASSIGNMENT.sales s 
ON p.product_id = s.product_id 
WHERE s.sale_date >= last_sale_date-INTERVAL '6 months'
GROUP BY p.product_name ;


-- 48. Write a query to select the products with a price range between $200 and $800, and find the total quantity sold for each.
SELECT 	p.product_name ,
		p.price ,
		SUM(s.quantity_sold ) AS total_quantity_sold 
FROM ASSIGNMENT.products p 
JOIN ASSIGNMENT.sales s 
		ON p.product_id = s.product_id 
WHERE p.price BETWEEN 200 AND 800
GROUP BY p.product_name , p.price 
ORDER BY total_quantity_sold  desc;

-- 49. Write a query to find the customers who spent the most money in the year 2023.
SELECT 	concat(c.first_name , ' ', c.last_name ) AS full_name, 
		SUM(s.total_amount ) AS total_amount_spent
FROM ASSIGNMENT.customers c 
JOIN ASSIGNMENT.sales s 
		ON c.customer_id = s.customer_id 
WHERE s.sale_date BETWEEN '2023-01-01'  
		AND '2023-12-31'
GROUP BY full_name  
ORDER BY total_amount_spent DESC
LIMIT 5;


-- 50. Write a query to select the products that have been sold more than 100 times and have a price greater than 200.
SELECT 
	p.product_name ,
	p.price ,
	count(s.sale_id ) AS times_sold 
FROM ASSIGNMENT.products p
JOIN ASSIGNMENT.sales s 
		ON p.product_id = s.product_id 
WHERE p.price  > 200
GROUP BY p.product_name, p.price
HAVING count(s.sale_id ) > 100
ORDER BY times_sold DESC ;


-- SUBQUERY QUESTIONS

-- 51. Which customers have spent more than the average spending of all customers?
SELECT AVG(s.total_amount )
FROM ASSIGNMENT.sales s ;

SELECT 
	concat(c.first_name , ' ', c.last_name ) AS full_name,
	s.total_amount 
FROM ASSIGNMENT.sales s 
JOIN ASSIGNMENT.customers c 
		ON s.customer_id = c.customer_id 
WHERE s.total_amount > (SELECT AVG(s.total_amount )
						FROM ASSIGNMENT.sales s );


-- 52. Which products are priced higher than the average price of all products?
SELECT p.product_name , p.price 
FROM ASSIGNMENT.products p 
WHERE p.price > (SELECT AVG(p.price )
						FROM ASSIGNMENT.products p);

-- 53. Which customers have never made a purchase?
SELECT 
    CONCAT(c.first_name, ' ', c.last_name) AS full_name,
    c.customer_id
FROM ASSIGNMENT.customers c
WHERE c.customer_id NOT IN (
    SELECT s.customer_id 
    FROM ASSIGNMENT.sales s
)
ORDER BY full_name ;


-- 54. Which products have never been sold?
SELECT 
	p.product_name,
	p.product_id 
FROM ASSIGNMENT.products p
WHERE p.product_id  NOT IN (
			SELECT s.product_id 
			FROM ASSIGNMENT.sales s 
)
ORDER BY p.product_name ;


-- 55. Which customer made the single most expensive purchase (total amount)?
SELECT 
	concat(c.first_name , ' ', c.last_name ) AS full_name,
	s.total_amount 
FROM ASSIGNMENT.customers c 
JOIN ASSIGNMENT.sales s 
		ON c.customer_id = s.customer_id 
WHERE  s.total_amount = (
						SELECT MAX(s.total_amount )
						FROM ASSIGNMENT.sales s
);

-- 56. Which products have total sales greater than the average total sales across all products?
SELECT 	p.product_name ,
		s.total_amount 
FROM ASSIGNMENT.products p 
JOIN ASSIGNMENT.sales s 
		ON p.product_id = s.product_id 
WHERE s.total_amount > ( 
					SELECT AVG(s.total_amount )
					FROM ASSIGNMENT.sales s 
);

-- 57. Which customers registered earlier than the average registration date?

-- Average of a date column can be calculated using; SELECT TO_TIMESTAMP(AVG(EXTRACT(EPOCH FROM registration_date)))::DATE FROM assignment.customers

SELECT 	concat(c.first_name , ' ', c.last_name ) AS full_name,
		c.registration_date 
FROM ASSIGNMENT.customers c  
WHERE c.registration_date < (
		SELECT TO_TIMESTAMP(AVG(EXTRACT(EPOCH FROM registration_date)))::DATE 
		FROM assignment.customers
);

-- 58. Which products have a price higher than the average price within their own category?
SELECT
		p.product_name  ,
		p.category ,
		p.price 
FROM ASSIGNMENT.products p 
WHERE p.price > (
SELECT 
	round(AVG(p2.price ), 2)
	FROM ASSIGNMENT.products p2
	WHERE p.category = p2.category 
); 

-- 59. Which customers have spent more than the customer with ID = 10?

SELECT 	concat(c.first_name , ' ', c.last_name ) AS full_name,
		s.sale_id ,
		s.total_amount 
FROM ASSIGNMENT.customers c 
JOIN ASSIGNMENT.sales s 
		ON c.customer_id = s.customer_id 
WHERE s.total_amount  > (
		SELECT s.total_amount 
		FROM ASSIGNMENT.sales s 
		WHERE s.customer_id = 10
);

-- 60. Which products have total quantity sold greater than the overall average quantity sold?
SELECT	
		p.product_name , 
		s.quantity_sold 
FROM ASSIGNMENT.products p 
JOIN ASSIGNMENT.sales s 
		ON p.product_id = s.product_id 
WHERE s.quantity_sold > (
				SELECT round(AVG(s.quantity_sold )) 
				FROM ASSIGNMENT.sales s 
);

-- COMMON TABLE EXPRESSIONS (CTEs)

-- 61. Create an intermediate result that calculates the total amount spent by each customer,
--     then determine which customers are the top 5 highest spenders.

WITH amount_per_customer AS (
		SELECT 
				c.customer_id ,
				c.first_name  , 
				c.last_name ,
				sum(s.total_amount ) AS total_amount_spent
		FROM 
				ASSIGNMENT.sales s
		JOIN 	
				ASSIGNMENT.customers c 
				ON s.customer_id = c.customer_id
		GROUP BY 
				c.customer_id,
				c.first_name,
				c.last_name 
) 
SELECT *
FROM amount_per_customer
ORDER BY total_amount_spent DESC 
LIMIT 5;



-- 62. Create an intermediate result that calculates total quantity sold per product,
--     then determine which products are the top 3 most sold.
WITH quantity_sold_per_product AS (
	SELECT 
		p.product_id ,
		p.product_name ,
		SUM(s.quantity_sold ) AS total_quantity_old
	FROM 
		ASSIGNMENT.products p 
	JOIN 
		ASSIGNMENT.sales s 
			ON p.product_id = s.product_id
	GROUP BY 
		p.product_id ,
		p.product_name 
)
SELECT 
	product_name,
	total_quantity_old 
FROM  quantity_sold_per_product 
ORDER BY total_quantity_old  DESC 
LIMIT 3;


-- 63. Create an intermediate result showing total sales per product category,
--     then determine which category generates the highest revenue.

WITH total_sales_per_category AS (
	SELECT 
		p.category, 
		SUM(s.total_amount ) AS total_revenue 
	FROM 
		ASSIGNMENT.products p 
	JOIN
		ASSIGNMENT.sales s
			ON p.product_id = s.product_id
	GROUP BY 
		p.category 
)
SELECT 
	category,
	total_revenue,  
	rank() over(ORDER BY total_revenue DESC ) AS category_rank
FROM total_sales_per_category 
ORDER BY total_sales_per_category DESC 
;
		
-- 64. Create an intermediate result that calculates the number of purchases per customer,
--     then identify customers who purchased more than twice.

WITH no_of_purchase_per_customer AS (
	SELECT 
		concat(c.first_name ,' ', c.last_name ) AS full_name,
		count(*) AS no_of_purchases
	FROM 
		ASSIGNMENT.customers c
	JOIN 
		ASSIGNMENT.sales s 
			ON c.customer_id = s.customer_id 
	GROUP BY
		c.first_name ,
		c.last_name 
)
SELECT *
FROM no_of_purchase_per_customer 
WHERE no_of_purchases  > 1
;

-- 65. Create an intermediate result that calculates the total quantity sold per product,
--     then determine which products sold more than the average quantity sold.

--WITH total_product_sold AS (
		SELECT 
				p.product_id ,
				p.product_name ,
				SUM (S.quantity_sold ) AS total_per_product_sold
		FROM ASSIGNMENT.products p
		JOIN ASSIGNMENT.sales s 
			ON p.product_id = s.product_id 
		GROUP BY p.product_id ,
				 p.product_name;
),
	avg_quantity_sold AS (
		SELECT AVG(s.quantity_sold ) AS avg_qnty_sold
		FROM ASSIGNMENT.sales s
)
SELECT  
		product_id,
		product_name 
FROM total_product_sold
CROSS JOIN avg_quantity_sold 
WHERE total_product_sold > avg_qnty_sold 
ORDER BY total_product_sold
;

    
-- 66. Create an intermediate result that calculates total spending per customer,
--     then determine which customers spent more than the average spending.
WITH total_spending AS (
	SELECT 
		c.first_name ,
		c.last_name ,
		SUM(s.total_amount ) AS total_spending_per_customer
	FROM ASSIGNMENT.sales s
	JOIN ASSIGNMENT.customers c 
		ON s.customer_id = c.customer_id
	GROUP BY c.first_name ,
			 c.last_name  
), 
	AVG_SPENDING AS (
		SELECT AVG(s.total_amount) avg_s
		FROM ASSIGNMENT.sales s
)
SELECT 
	first_name ,
	last_name,
	total_spending_per_customer
FROM total_spending
CROSS JOIN AVG_SPENDING a
WHERE total_spending_per_customer > a.avg_s 
ORDER BY total_spending.total_spending_per_customer 
;

-- 67. Create an intermediate result that calculates total revenue per product,
--     then list the products ordered from highest revenue to lowest.
WITH revenue_per_product AS (
	SELECT 
			p.product_id ,
			p.product_name, 
			SUM(s.total_amount ) AS rev_product
	FROM ASSIGNMENT.products p 
	JOIN  ASSIGNMENT.sales s
			ON p.product_id = s.product_id 
	GROUP BY p.product_id ,
			 p.product_name 
)
SELECT 	product_id,
		product_name,
		rev_product,
		RANK() over(ORDER BY rev_product desc) AS product_position
FROM revenue_per_product 
;



-- 68. Create an intermediate result showing monthly sales totals,
--     then determine which month had the highest revenue.
WITH monthly_sales AS (
		SELECT 
			EXTRACT (MONTH FROM s.sale_date ) AS month_of_sales,
			sum(s.total_amount) AS mn_sales
		FROM ASSIGNMENT.sales s 
		GROUP BY month_of_sales
),
	max_sales AS (
		SELECT 
			MAX(mn_sales ) AS highest_sales
		FROM monthly_sales  
)
SELECT month_of_sales,
		highest_sales 
FROM monthly_sales
JOIN max_sales
	ON mn_sales  = highest_sales 
;



-- 69. Create an intermediate result that calculates the number of sales per product,
--     then determine which products were purchased by more than three customers.
WITH no_of_psales AS (
		SELECT 
			p.product_id ,
			p.product_name ,
			count(s.sale_id ) AS number_of_sales
		FROM ASSIGNMENT.products p 
		JOIN ASSIGNMENT.sales s 
			ON p.product_id = s.product_id 
		GROUP BY  p.product_id ,
					p.product_name
),	no_of_csales AS 
(	SELECT 
	 	count(DISTINCT s.customer_id ) AS times_bought
	FROM ASSIGNMENT.sales s 
)
SELECT product_id,
		product_name,
		times_bought 
FROM no_of_psales  
CROSS JOIN no_of_csales  
WHERE times_bought > 3
;


-- 70. Create an intermediate result showing total quantity sold per product,
--     then identify products that sold less than the average quantity sold.
SELECT 
		p.product_name ,
		count(s.product_id ) AS times_sold
FROM ASSIGNMENT.products p 
JOIN ASSIGNMENT.sales s 
	ON p.product_id = s.product_id 
GROUP BY p.product_name 
	; 


-- WINDOW FUNCTION QUESTIONS

-- 71. Rank customers based on the total amount they have spent.
SELECT 	
		c.first_name , 
		c.last_name,
		s.total_amount ,
		RANK () OVER (ORDER BY s.total_amount DESC ) AS customer_position
FROM ASSIGNMENT.customers c 
JOIN ASSIGNMENT.sales s 
ON c.customer_id = s.customer_id;

-- 72. Rank products based on total quantity sold.
SELECT 
	p.product_name ,
	s.quantity_sold ,
	RANK () OVER(ORDER BY S.quantity_sold DESC ) AS product_position
FROM ASSIGNMENT.products p 
JOIN ASSIGNMENT.sales s 
ON p.product_id = s.product_id ;


-- 73. Identify the 3rd highest spending customer.
WITH customer_rank AS (
	SELECT 
			c.first_name ,
			c.last_name ,
			s.total_amount ,
			RANK () OVER (ORDER BY s.total_amount DESC ) AS spending_rank 
	FROM ASSIGNMENT.customers c 
	JOIN ASSIGNMENT.sales s 
	ON c.customer_id = s.customer_id 
	LIMIT 3
)
SELECT *
FROM customer_rank 
WHERE spending_rank = 3;


-- 74. Identify the 2nd most expensive product.
WITH product_ranking AS (
	SELECT  p.product_name ,
			p.price ,
			RANK () Over(ORDER BY p.price  DESC ) AS product_rank
	FROM ASSIGNMENT.products p 
)
SELECT *
FROM product_ranking 
WHERE product_rank = 3;
;


-- 75. Show the ranking of products within each category based on price.
SELECT 
		p.category, 	
		p.product_name,
		RANK () OVER (PARTITION BY p.category  ORDER BY p.price DESC )
FROM ASSIGNMENT.products p 
;


-- 76. Show the ranking of customers based on the number of purchases they made.





-- 77. Show the running total of sales amounts ordered by sale_date.





-- 78. Show the previous sale amount for each sale ordered by sale_date.





-- 79. Show the next sale amount for each sale ordered by sale_date.





-- 80. Divide customers into 4 groups based on total spending.





-- =====================================================
-- ADVANCED ANALYTICAL QUESTIONS
-- =====================================================

-- 81. Which customers bought products in more than one category?
SELECT c.first_name ,
		c.last_name ,
		p.category ,
		s.customer_id 
FROM ASSIGNMENT.customers c 
JOIN ASSIGNMENT.products p 
	ON c.customer_id = p.product_id 
JOIN ASSIGNMENT.sales s 
	ON p.product_id = s.product_id ;


-- 82. Which customers purchased products within 7 days of registering?
WITH reg_diff AS (
SELECT 
		c.first_name , 
		c.last_name ,
		c.registration_date,
		s.sale_date,
		MIN(S.sale_date ) AS first_sale_date,
		MAX(s.sale_date-c.registration_date ) AS days_to_first_purchase
FROM ASSIGNMENT.customers c 
JOIN ASSIGNMENT.sales s 
ON c.customer_id = s.customer_id
GROUP BY 	c.first_name ,
			c.last_name ,
			c.registration_date ,
			s.sale_date 
)
SELECT *
FROM reg_diff 
WHERE  days_to_first_purchase  BETWEEN 1 AND 7
ORDER BY days_to_first_purchase 
;


-- 83. Which products have lower stock remaining than the average stock quantity?
WITH product_stock AS (
SELECT 
		p.product_name ,
		i.stock_quantity 
FROM ASSIGNMENT.products p 
JOIN ASSIGNMENT.inventory i 
	ON p.product_id = i.product_id 
),	avg_stock AS (
SELECT CAST(AVG(i.stock_quantity ) AS INT) AS avg_quantity
FROM ASSIGNMENT.inventory i 
)
SELECT *
FROM product_stock 
CROSS JOIN avg_stock 
WHERE stock_quantity < avg_quantity 
ORDER BY avg_quantity DESC 
;


-- 84. Which customers purchased the same product more than once?
WITH bought_times AS (
SELECT 
		c.first_name ,
		c.last_name ,
		p.product_name ,
		COUNT(S.product_id ) AS times_bought 
FROM ASSIGNMENT.customers c 
JOIN ASSIGNMENT.sales s 
	ON c.customer_id = s.customer_id 
JOIN ASSIGNMENT.products p 
	ON p.product_id = s.product_id 
GROUP BY 	c.first_name ,
			c.last_name, 
			p.product_name 
)
SELECT *
FROM bought_times 
WHERE times_bought >= 2
;


--the query returned blank, so I added a transaction in the customer sales just to check if this code works 

INSERT INTO assignment.Sales 
(sale_id, customer_id, product_id, quantity_sold, sale_date, total_amount) 
VALUES
(16, 1, 1, 1, '2023-07-15', 999.99);

--checking if the value was added and is above 1
SELECT 
		c.customer_id ,
		c.first_name ,
		c.last_name ,
		p.product_name ,
		COUNT(S.product_id ) AS times_bought 
FROM ASSIGNMENT.customers c 
JOIN ASSIGNMENT.sales s 
	ON c.customer_id = s.customer_id 
JOIN ASSIGNMENT.products p 
	ON p.product_id = s.product_id 
GROUP BY 	
			c.customer_id ,
			c.first_name ,
			c.last_name, 
			p.product_name;

-- 85. Which product categories generated the highest total revenue?
SELECT	 p.category ,
		SUM(s.total_amount ) as product_revenue
FROM ASSIGNMENT.products p 
JOIN ASSIGNMENT.sales s
	ON p.product_id = s.product_id
GROUP BY p.category 
ORDER BY product_revenue DESC 
LIMIT 1
;


-- 86. Which products are among the top 3 most sold products?
SELECT 
		p.product_name ,
		SUM(s.quantity_sold) AS total_sold_quantity
FROM ASSIGNMENT.products p 
JOIN ASSIGNMENT.sales s 
	ON p.product_id = s.product_id
GROUP BY p.product_name
ORDER BY total_sold_quantity DESC 
LIMIT 3
;


-- 87. Which customers purchased the most expensive product?
WITH customer_name AS (
SELECT 
 	C.first_name ,
 	C.last_name ,
 	p.product_name ,
 	p.price 
 FROM ASSIGNMENT.customers c
JOIN ASSIGNMENT.sales s 
	ON C.customer_id = S.customer_id 
JOIN ASSIGNMENT.products p 
	ON s.product_id  = p.product_id 
),
expensive_product AS (
SELECT MAX(p.price) highest_price
FROM ASSIGNMENT.products p 
)
SELECT *
FROM customer_name 
CROSS JOIN expensive_product 
WHERE highest_price = price 
;

--88. which products were purchased by the highest number of unique customers?



-- 89. Which customers made purchases above the average sale amount?
WITH customer_purchase AS (
SELECT 
		c.first_name ,
		c.last_name, 
		SUM(s.total_amount ) total_purcahse
FROM ASSIGNMENT.customers c 
JOIN ASSIGNMENT.sales s 
	ON c.customer_id = s.customer_id 
GROUP BY 
		c.first_name ,
		c.last_name  
),
	product_avg_sales AS (
SELECT round (AVG(s.total_amount ), 2) AS avg_sales
FROM ASSIGNMENT.sales s 
)
SELECT 
		first_name ,
		last_name ,
		total_purcahse ,
		avg_sales 
FROM customer_purchase 
CROSS JOIN product_avg_sales 
WHERE total_purcahse > avg_sales 
;


-- 90. Which customers purchased more products than the average quantity purchased per customer?
WITH customer_purchase AS (
SELECT 
		c.first_name ,
		c.last_name, 
		SUM(s.quantity_sold  ) total_quantity
FROM ASSIGNMENT.customers c 
JOIN ASSIGNMENT.sales s 
	ON c.customer_id = s.customer_id 
GROUP BY 
		c.first_name ,
		c.last_name  
),
	avg_quantity_purchased AS (
SELECT CAST( AVG(s.quantity_sold  )AS int ) AS avg_quantity
FROM ASSIGNMENT.sales s 
)
SELECT 
		first_name ,
		last_name ,
		total_quantity ,
		avg_quantity
FROM customer_purchase 
CROSS JOIN avg_quantity_purchased 
WHERE total_quantity  > avg_quantity 
;


-- ADVANCED WINDOW + ANALYTICAL PROBLEMS

-- 91. Which customers rank in the top 10% of spending?

-- 92. Which products contribute to the top 50% of total revenue?


-- 93. Which customers made purchases in consecutive months?

-- 94. Which products experienced the largest difference between stock quantity and total quantity sold?

-- 95. Which customers have spending above the average spending of their membership tier?

-- 96. Which products have higher sales than the average sales within their category?

-- 97. Which customer made the largest single purchase relative to their total spending?

-- 98. Which products rank among the top 3 most sold products within each category?
SELECT 
	p.category ,
	p.product_name, 
	s.quantity_sold, 
	RANK () OVER (PARTITION BY p.category  ORDER BY s.quantity_sold DESC ) AS product_rank
FROM ASSIGNMENT.products p 
JOIN ASSIGNMENT.sales s 
	ON p.product_id = s.product_id
;

-- 99. Which customers are tied for the highest total spending?

-- 100. Which products generated sales every year present in the dataset?


WITH product_sales_by_year AS (
SELECT  
		p.product_name,
		string_agg(DISTINCT  EXTRACT (YEAR FROM s.sale_date) :: text, ',') AS years_sold,
		count(DISTINCT EXTRACT (YEAR FROM s.sale_date ) ) AS num_of_years
FROM ASSIGNMENT.sales s
JOIN ASSIGNMENT.products p
	ON s.product_id = p.product_id 
GROUP BY p.product_name
),
	total_num_of_years AS (
SELECT 
	count(DISTINCT EXTRACT (YEAR FROM s.sale_date ) ) AS total_years_in_dataset
FROM ASSIGNMENT.sales s
)
SELECT 
	product_name,
	years_sold
FROM product_sales_by_year
CROSS JOIN total_num_of_years
WHERE num_of_years = total_years_in_dataset
ORDER BY product_name
;
-- the above code retuned black, so I Inserted a new sales record for a product ID that happend in 2023 and 2024 in Sales table
INSERT INTO assignment.Sales 
(sale_id, customer_id, product_id, quantity_sold, sale_date, total_amount) 
VALUES
(17, 1, 1, 1, '2024-06-14', 999.99);

SELECT *
FROM ASSIGNMENT.sales s ;


-- 101. Update the products table to assign a price_category as Expensive (price > 1000), Moderate (price between 500 and 1000), or Affordable (price < 500) using CASE WHEN
ALTER TABLE ASSIGNMENT.products  
ADD price_category varchar (50);

SELECT product_name ,
		price,
		price_category
FROM ASSIGNMENT.products;

UPDATE ASSIGNMENT.products 
SET price_category = 
CASE 
	WHEN price >= 1000 THEN 'Expensive'
	WHEN price >= 500 THEN 'Moderate'
	ELSE 'Affordable'
END;

-- 102. Update the customers table to assign a customer_level based on total spending as VIP (>20000), Regular (10000–20000), or New (<10000) using CASE WHEN
ALTER TABLE ASSIGNMENT.customers
ADD customer_level varchar (10);

WITH customer_spending AS (
	SELECT 
			s.customer_id ,
			SUM(s.total_amount ) total_spending
	FROM ASSIGNMENT.sales s
	GROUP BY s.customer_id 
) 
UPDATE ASSIGNMENT.customers c
SET customer_level =
	CASE 
		WHEN total_spending >= 1200 THEN  'VIP'
		WHEN total_spending >= 600 THEN 'Regular'
		ELSE 'New'
	END
FROM customer_spending
WHERE customer_spending.customer_id = c.customer_id 
;

--The table returned blank, so, I adjusted the metrics: >= 1200 VIP, >= 600 REGULAR below 600 New
ALTER TABLE ASSIGNMENT.customers 
DROP customer_level ;


SELECT 
	c.first_name ,
	c.last_name ,
	SUM(s.total_amount ) AS total_spending,
	c.customer_level
FROM ASSIGNMENT.customers c
JOIN ASSIGNMENT.sales s 	
	ON c.customer_id = s.customer_id 
GROUP BY 
		c.first_name ,
		c.last_name ,
		c.customer_level
;


-- 103. Update the products table to assign a stock_status as Low Stock or Sufficient Stock based on stock_quantity using CASE WHEN

-- 104. Display each customer’s registration year from the registration_date
SELECT 
	c.first_name ,
	c.last_name ,
	c.registration_date ,
	EXTRACT (YEAR FROM c.registration_date) AS registration_year
FROM ASSIGNMENT.customers c ;


-- 105. Count how many customers registered in each year

WITH registration_year AS (
		SELECT 
			EXTRACT (YEAR FROM c.registration_date) AS registration_year,
			count(c.customer_id ) AS number_of_customers
		FROM ASSIGNMENT.customers c
		GROUP BY EXTRACT (YEAR FROM c.registration_date) 
)
SELECT * 
FROM registration_year 
ORDER BY registration_year 
;

-- 106. Find the total sales amount for each month

SELECT
	TO_CHAR(S.sale_date , 'Mon') AS month_of_sale,
	SUM(s.total_amount ) AS total_sales_per_month
FROM ASSIGNMENT.sales s
GROUP BY 	
		TO_CHAR(S.sale_date , 'Mon'),
		EXTRACT(MONTH FROM s.sale_date)	
ORDER BY EXTRACT(MONTH FROM s.sale_date) ASC ;


-- 107. Show all sales made in the year 2023
WITH sales_of_year AS (
SELECT 
	DISTINCT EXTRACT(YEAR FROM s.sale_date) AS year_of_sale,
	sum(s.total_amount) total_sales
FROM ASSIGNMENT.sales s
GROUP BY DISTINCT EXTRACT(YEAR FROM s.sale_date)
)
SELECT *
FROM sales_of_year
WHERE year_of_sale = '2023';

-- 108. Find the total sales amount for each year
SELECT 
	DISTINCT EXTRACT(YEAR FROM s.sale_date) AS year_of_sale,
	sum(s.total_amount) total_sales
FROM ASSIGNMENT.sales s
GROUP BY DISTINCT EXTRACT(YEAR FROM s.sale_date)
;

-- 109. Calculate the number of days each customer has been registered (from registration_date to current date)



-- 110. Display each sale and extract the year and month from the sale date


SELECT 
		s.sale_id,
		s.sale_date,
		s.total_amount,
		TO_CHAR(s.sale_date, 'Month') AS month_of_sale,
		EXTRACT (YEAR FROM s.sale_date) AS year_of_sale
FROM ASSIGNMENT.sales s 


-- 111. Display each customer’s email and replace null values with 'No Email Provided' using COALESCE



-- 112. Find customers who do not have an email address
SELECT *
FROM ASSIGNMENT.customers c
WHERE c.email IS NULL 
;


-- 113. Find products that have never been sold using a subquery

-- 114. Find customers who have not made any purchases using a subquery

-- 115. Update the products table to assign a price_category (Premium, Standard, Budget) based on price using CASE WHEN

-- 116. Create a PostgreSQL function/procedure that takes a minimum revenue as input and returns all products whose total sales exceed that value

-- 117. Create a PostgreSQL function/procedure that takes a customer_id as input and returns the total amount spent by that customer

-- 118. Create a PostgreSQL function/procedure that takes a start_date and end_date as input and returns the number of orders made within that date range

-- 119. Create a PostgreSQL stored procedure that inserts a new record into the sales table 

-- 120. Create an index on the product_id column in the sales table to improve join performance

-- 121. Create an index on the registration_date column in the customers table to improve filtering by date

-- 122. Write a transaction that inserts a new sale using sale_id, customer_id, product_id, quantity_sold, sale_date, and total_amount, then updates the corresponding product stock_quantity, ensuring both operations succeed or fail together

-- 123. Write a transaction that updates a customer’s email and rolls back the change if the email is invalid

-- 124. Create a view that shows total revenue per product

-- 125. Create a view that shows each customer and their total spending

-- 126. Use UNION to combine a list of all customer first names and product names into a single column

-- 127. Use INTERSECT to find values that appear in both a list of customer IDs and a list of customer IDs who made purchases

-- 128. Perform an anti-join to find products that have never been sold using LEFT JOIN

-- 129. Use NOT EXISTS to find customers who have not made any purchases

-- 130. Cast the price column to an integer and display it alongside the original price

-- 131. Convert registration_date to text format and display it in 'YYYY-MM' format

-- 132. The following query returns an error due to improper GROUP BY usage. Identify and fix the issue
-- SELECT product_id, product_name, SUM(total_amount) FROM sales GROUP BY product_id;

-- 133. The following query incorrectly filters aggregated results using WHERE. Identify and correct it
-- SELECT product_id, SUM(total_amount) FROM sales WHERE SUM(total_amount) > 1000 GROUP BY product_id;

-- 134. The following query returns incorrect results because it uses the wrong join condition. Identify and fix it
-- SELECT *
-- FROM assignment.sales s
-- JOIN assignment.products p
--   ON s.customer_id = p.product_id;

-- 135. Replace NULL email values with 'No Email Provided' using COALESCE if any

-- 136. Trim any leading or trailing spaces from customer first names if any

-- 137. Convert all customer emails to lowercase if any

-- 138. Replace empty strings in phone numbers with NULL if any

-- 139. Extract the year from registration_date and handle any NULL dates gracefully if any
SELECT 
		c.customer_id,
		EXTRACT (YEAR FROM c.registration_date)
FROM ASSIGNMENT.customers c ;



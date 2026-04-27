### A deep dive into SQL's Subquerrie & CTEs 

In this project we were asiignment over 100 sql questions to work on. This is a project on sales Data Analysis.

Available tables:
- Customer table;
- Sales table;
- Inventory table;
- The project contains dataset on sales. 

I did simple Exploratory Data Analysis as shown below:

```sql
-- 4. Write a query to find the average price of all products from the `Products` table.
SELECT round(AVG(p.price ),2)
FROM ASSIGNMENT.products p; 

-- 5. Write a query to find the total sales amount across all records from the `Sales` table.
SELECT SUM(S.total_amount )
FROM ASSIGNMENT.sales s ;

-- 6. Write a query to select distinct membership statuses from the `Customers` table.
SELECT DISTINCT  c.membership_status 
FROM ASSIGNMENT.customers c;

```
I tackled questions on SQL Join

```SQL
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

```
I tackled a few questions on Subquries 

```sql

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

```

I also worked on CTEs-Common Table Expression

```sql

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

```
This has been a challenge that I walked on. 

I had to research, unlearn and relearn as such, I ended up uncovering new tricks that were interesting.

This is still an ongoing project that am still working on the unaswred quewstsions. They are less than 30.
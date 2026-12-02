-- Aggregation ka simple matlab hai: Multiple rows ke data ko combine karke ek summary ya result nikalna.

-- SQL mein aggregation ke liye Aggregate Functions use hote hain.
-- Common Aggregate Functions
-- Function	Kaam
-- COUNT()	Total records count karta hai
-- SUM()	Total sum nikalta hai
-- AVG()	Average nikalta hai
-- MAX()	Sabse bari value deta hai
-- MIN()	Sabse choti value deta hai
-- GROUP BY SQL mein rows ko kisi specific column ki same values ke according groups mein divide karta ha
-- Note: Jab JOIN ke saath GROUP BY use karo, toh SELECT mein jo 
--       columns aggregate functions (COUNT, SUM, AVG etc.) mein nahi hain,
--       un sab ko GROUP BY mein bhi define karna zaroori hai
-- HAVING Agar tum sirf un departments ko show karna chahte ho jahan 2 se zyada employees hain
--              WHERE	                                HAVING
-- Individual rows filter karta hai	                Groups filter karta hai
-- GROUP BY se pehle logically execute hota hai	    GROUP BY ke baad logically execute hota hai
-- Normal conditions	                            Aggregate conditions


-- Give me total count customers on our platgorm

SELECT * FROM customers;

-- count ko agar sra table pa kra to sra row ko count kr show kr da ga
-- pr jb kisi column pr kra to (Null value show ni kra ga) count m null ka bagar kra ga
SELECT COUNT(*) AS cus_count,
    COUNT(referred_by) AS refer_count FROM customers;


SELECT DISTINCT country from customers;
SELECT COUNT(DISTINCT country) from customers;

-- Give me total revenue 

SELECT * from order_items;

SELECT order_item_id, quantity,
    unit_price,
    quantity * unit_price AS total_selling_val
    FROM order_items;

SELECT SUM(quantity * unit_price) AS total_revenue
    FROM order_items;

-- Give average price of product across all product
SELECT ROUND(AVG(price),2) AS avg_price FROM products;

-- Give me min and max price of Product
SELECT price FROM products ORDER BY price;

SELECT MIN(price) AS minimum_price,
    MAX(price) AS maimum_price FROM products;



SELECT COUNT(*) AS total_product,
    ROUND(AVG(price),2) AS averate_price,
    MIN(price) AS Min_price,
    MAX(price) AS max_price,
    sum(stock_quantity) AS total_stock
FROM products;

-- Give me total number of products in each category

SELECT count(*) FROM products;

SELECT category_id, count(*) FROM products
GROUP BY category_id;

-- Give me total number of active and inactive products
-- in each category
SELECT * from products;

SELECT category_id, is_active, count(*) 
FROM products
GROUP BY category_id, is_active;

-- Give me total number of active and inactive products
-- in category
-- join & group by ake sth
SELECT p.category_id, 
        c.category_name, count(*)
FROM products AS p
LEFT JOIN categories AS c ON c.category_id = p.category_id
GROUP BY p.category_id, c.category_name;


-- Give me total number of products in each category
-- and give me categores having > 5 products
SELECT category_id, count(*) FROM products
GROUP BY category_id
HAVING count(*) > 2;


-- Find departments having more than one employee,
-- where their combined salary of whole department exceeds 200000

SELECT * FROM employess;

SELECT department_id, 
        sum(salary) AS total_dp_salary, 
        COUNT(*) 
        from employess
GROUP BY department_id, salary
HAVING count(*) >1 AND sum(salary) > 200000;


SELECT job_title
from employess
GROUP BY job_title;


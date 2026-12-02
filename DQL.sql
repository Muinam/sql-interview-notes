-- Data Query Language
-- Select
-- As
-- Distinct (Unique value get in column)
-- Filtering
-- where
-- AND, OR, NOT
-- BETWEEN 
-- IN
-- LIKE (is ka sth % use krna ha jis name ko search kr rha aus ka start or end pr lgna h)
-- IS/ IS NOT (operator mostly NULL values check karne ke liye use hota hai.)
-- COALESCE (agar column ma koi value h to thek or agar NULL ha to aus ko kisi string sa replace krta h)
-- ORDER BY ASC/DESC
-- limit
-- OFFSET ka use records ko skip karne ke liye hota hai
-- Select
SELECT *
from products;
SELECT product_id,
    product_name AS p_name,
    -- columnn ka custom name dyna ka liya 
    stock_quantity
FROM products;
SELECT *
FROM customers;
SELECT country
FROM customers;
-- only Unique country search in clumn
SELECT DISTINCT country
FROM customers;
-- Filtering
SELECT *
FROM products;
SELECT *
FROM products
WHERE price >= 50000;
-- only provide the 50000 more price product
-- AND ka sth dono filter correct hona chahiya
SELECT *
FROM products
WHERE stock_quantity > 0
    AND price > 3000;
-- OR ka sth ake filter bhi correct ho chal jai ga
SELECT *
from products
WHERE stock_quantity < 5
    OR price < 3000;
-- Give me products which are not active
SELECT *
from products
WHERE NOT is_active;
-- agar ma ake range ma answer cha rha hu to 
-- ake Query ko likhna ka do tarika h
SELECT *
FROM products
WHERE price > 3000
    and price < 50000;
SELECT *
FROM products
WHERE price BETWEEN 3000 AND 50000;
-- Give me product from electronis as well as books and other
SELECT *
from products;
SELECT *
FROM categories;
SELECT *
FROM products
WHERE category_id = 1
    OR category_id = 3;
-- agar or cate_id chahi ho to or ka sth add krna ho pr is ki jga (IN) use karo
SELECT *
from products
WHERE category_id IN (1, 3, 5);
-- Give me product having product name starting with 'wireless'
INSERT INTO products(product_name, price, stock_quantity, category_id)
VALUES('wireless Keyboard', 1500, 30, 1),
    ('wireless headphone', 3000, 10, 1),
    ('wireless light', 2000, 20, 1);
SELECT *
FROM products;
SELECT *
FROM products
WHERE product_name LIKE 'wireless%';
-- Give me customers who does not have phone number
SELECT *
FROM customers;
SELECT *
from customers
WHERE phone is NULL;
-- Null value replace the string
SELECT first_name,
    last_name,
    COALESCE(phone, 'Number Unavaiable') AS phone,
    -- agar as use na kra to column ka name coalesce kr dyta h
    referred_by
FROM customers;
-- Give me product from cheapest to expensive order
SELECT *
FROM products
ORDER BY price ASC;
-- Give me product form cheap to exp price for each category_id
SELECT *
FROM products
ORDER BY category_id,
    price;
-- dono pr asc/desc lga skta h 
-- Give me most enpensive produsts
SELECT *
FROM products
ORDER BY price DESC;
SELECT *
FROM products
ORDER BY price DESC
LIMIT 5;
-- pagination
SELECT *
FROM products
ORDER BY product_id OFFSET 1;
SELECT *
FROM products
ORDER BY product_id
LIMIT 3 OFFSET 3;
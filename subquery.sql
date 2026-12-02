-- Give me all the customer having at least one cancelled order

SELECT * FROM customers;

SELECT * FROM orders;

SELECT * FROM 
    customers AS c
    LEFT JOIN orders as o
    ON c.customer_id = o.customer_id
    WHERE o.status = 'cancelled';

-- Subquery
SELECT * FROM customers
WHERE customer_id IN(
    SELECT customer_id from orders WHERE status ='cancelled'
);


-- Give me all the products which are having price > average
-- price across all products

SELECT * FROM products
WHERE price > (
    SELECT avg(price) FROM products
);

-- Give me sales on category level
-- Give me categores having sales > 500
SELECT * FROM orders;
SELECT * from order_items;
SELECT * FROM products;

-- simple query
SELECT p.category_id,
    SUM(oi.quantity * oi.unit_price) AS category_total
FROM order_items AS oi
LEFT JOIN products AS p ON p.product_id = oi.product_id
GROUP BY p.category_id
;


-- Derived query
SELECT * from (
    SELECT p.category_id,
    SUM(oi.quantity * oi.unit_price) AS category_total
FROM order_items AS oi
LEFT JOIN products AS p ON p.product_id = oi.product_id
GROUP BY p.category_id
) AS category_status
LEFT join categories as c on c.category_id = category_status.category_id
where category_total > 6000;
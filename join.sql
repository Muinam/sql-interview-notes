-- JOIN (Default INNER JOIN hi hota h)
-- INNER JOIN (Dono tables mein sirf matching records return karta hai.)
-- ON: Ye condition define karta hai ke dono tables ke records kis column ki basis par match honge.
-- LEFT JOIN (Left table ke saare records return karta hai, chahe right table mein matching record ho ya nahi)
-- RIGHT JOIN (Right table ke saare records return karta hai, chahe left table mein matching record ho ya nahi)
-- FULL OUTER JOIN (Dono tables ke saare records return karta hai. Matching records combine ho jate hain aur non-matching columns mein NULL aata hai)
-- Give me all order insulding employee detail of the employee who
-- processed that order
SELECT *
FROM orders;
SELECT *
from employess;
UPDATE orders
SET employee_id = CASE
        WHEN order_id = 2 THEN 1
        WHEN order_id = 4 THEN 2
    END
WHERE order_id IN (2, 4);
-- IN DONO ko join krana h
SELECT *
FROM orders -- ya data show ni krta is ko alias krna ho ga
    JOIN employess ON employess = orders;
SELECT *
FROM orders AS o
    JOIN employess AS e ON e.employee_id = o.employee_id;
SELECT o.status,
    o.order_id,
    e.email,
    e.first_name
FROM orders AS o -- Exactly! Agar tum SELECT mein employee table ka koi column mention nahi karte, to employee table ka data output mein show nahi hoga
    INNER JOIN employess AS e ON o.employee_id = e.employee_id;
-- Give me all orders and include emplyee details of employee who process
-- that order and if it is directly coming from customer keep employee
-- detail empty
SELECT *
FROM orders AS o
    LEFT JOIN employess AS e ON o.employee_id = e.employee_id;
-- Right JOIN
SELECT *
FROM orders AS o
    RIGHT JOIN employess AS e ON o.employee_id = e.employee_id;
-- FULL OUTER JOIN
SELECT *
FROM orders AS o
    FULL OUTER JOIN employess AS e ON o.employee_id = e.employee_id;
-- Cross join very one table row join second table row every one
SELECT *
FROM departments
    CROSS JOIN categories;
-- Question
-- Give me all customers who did not place any order
SELECT *
FROM customers AS c -- all column 
    LEFT JOIN orders AS o ON c.customer_id = o.customer_id
WHERE status IS NULL;
SELECT c.first_name,
    c.email,
    o.status,
    o.order_id
FROM customers AS c
    LEFT JOIN orders AS o ON c.customer_id = o.customer_id
WHERE status IS NULL;
-- Give me orders which have not been paid
SELECT *
FROM orders;
SELECT *
FROM payments;
SELECT *
from orders as o
    LEFT JOIN payments as p ON o.order_id = p.order_id
WHERE p.status IN ('failed', 'refund');
-- Give information about all orders that are there in the DB
-- Include info about order_item, product, customer, and 
-- category the product belogns to
SELECT o.order_id,
    o.status,
    oi.product_id,
    oi.unit_price,
    p.product_name,
    p.price,
    c.category_name,
    cu.first_name,
    cu.last_name
from orders AS o
    LEFT JOIN order_items AS oi ON oi.order_id = o.order_id
    LEFT JOIN products AS p ON p.product_id = oi.product_id
    LEFT JOIN categories AS c ON c.category_id = p.category_id
    LEFT JOIN customers as cu ON cu.customer_id = o.customer_id;
-- Give me info about employees including thir manager's info
-- Self JOIN
SELECT emp.first_name,
    emp.last_name,
    manager_tbl.first_name,
    manager_tbl.last_name
from employess as emp
    LEFT JOIN employess As manager_tbl ON emp.manager_id = manager_tbl.employee_id;
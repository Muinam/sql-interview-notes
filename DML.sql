-- Data Manipulation Language
-- insert 
-- update
-- delete
--insert
INSERT INTO products (
        category_id,
        product_name,
        price,
        stock_quantity
    )
VALUES (1, 'Laptop', 85000.00, 15);
--update
SELECT *
from products;
UPDATE products
SET stock_quantity = 34
WHERE product_id = 1;
-- kis specifi cheez ka column ma value update krna
UPDATE products
set is_active = FALSE;
-- ake column ka sari row ki value update krna
UPDATE products
set price = price + 200;
UPDATE employess
SET department_id = 1
WHERE department_id = 3;
-- delete
SELECT *
from departments;
DELETE from departments;
-- all row deleted in the table
DELETE from departments
WHERE department_id = 3;
--check the order ma order item ma kitna item h(ON DELETE CASCADE check working or not)
SELECT *
FROM orders;
-- order_item_id: 1,2
SELECT *
from order_items
WHERE order_id = 1;
DELETE from orders
WHERE order_id = 1;
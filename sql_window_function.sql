-- Sql Window Function
-- PARTITION BY window function ke andar data ko groups mein divide karta hai, 
-- taake har group par separately calculation ya ranking ho, without removing original rows.

-- Give me total products's price sum on category level

SELECT category_id, SUM(price) FROM products
GROUP BY category_id; -- problem ka products ka table ma or bhi to column h vo ni ata groub by.

-- window func
SELECT category_id, product_name, price,
    SUM(price) OVER (PARTITION BY category_id) AS category_total_price
FROM products;

-- without effecting or reducing the table structure 
-- give me average price acrosss all products

SELECT * ,
 AVG(price) OVER () AS average_price
from products;

-- Give rank to a product based on how price it is

SELECT product_name, price,
    ROW_NUMBER() OVER (ORDER BY price DESC) AS product_row_num,
    RANK() OVER (ORDER BY price DESC) as prod_rank,
    DENSE_RANK() OVER (ORDER BY price DESC) as prod_dense_rank
FROM products;
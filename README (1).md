# SQL Revision Notes (PostgreSQL) - Interview Ready

These notes are made from my practice files: `DDL.sql`, `DML.sql`, `DQL.sql`, `join.sql`, `revision.sql`.
The files `aggregation.sql`, `subquery.sql`, `union.sql` and `sql_window_function.sql` were empty, so their sections below use standard SQL notes with my own tables.

**Practice database (e-commerce):** `departments`, `employess`, `categories`, `products`, `customers`, `orders`, `order_items`, `payments`.
> Note: my employee table is spelled `employess` (typo) in the files. Queries below keep that spelling so they run as-is.

---

## Table of Contents

1. [SQL Categories at a Glance](#1-sql-categories-at-a-glance)
2. [DDL - Data Definition Language](#2-ddl---data-definition-language)
3. [DML - Data Manipulation Language](#3-dml---data-manipulation-language)
4. [DQL - Data Query Language](#4-dql---data-query-language)
5. [Aggregation](#5-aggregation)
6. [JOINs](#6-joins)
7. [Subqueries](#7-subqueries)
8. [UNION](#8-union)
9. [Window Functions](#9-window-functions)
10. [Interview Answer Cheat Sheet](#10-interview-answer-cheat-sheet)
11. [Mistakes Found in My Practice Files](#11-mistakes-found-in-my-practice-files)

---

## 1. SQL Categories at a Glance

| Category | Full name | Purpose | Main commands |
|---|---|---|---|
| DDL | Data Definition Language | Create or change the **structure** (tables, columns) | `CREATE`, `ALTER`, `DROP`, `TRUNCATE` |
| DML | Data Manipulation Language | Change the **data** inside tables | `INSERT`, `UPDATE`, `DELETE` |
| DQL | Data Query Language | **Read** data | `SELECT` |
| DCL | Data Control Language | Give or take permissions | `GRANT`, `REVOKE` |
| TCL | Transaction Control Language | Control transactions | `COMMIT`, `ROLLBACK`, `SAVEPOINT` |

**Easy way to remember:** DDL = structure, DML = data change, DQL = data read.

> Interview note: some people put `SELECT` under DML. Both are accepted. Safe answer: "SELECT is commonly called DQL; some books group it under DML."

---

## 2. DDL - Data Definition Language

DDL changes the **structure** of the database, not the rows.

### 2.1 CREATE TABLE
Creates a new table with columns and rules.

```sql
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,      -- auto number, unique, not null
    department_name VARCHAR(50) NOT NULL   -- must have a value
);
```

### 2.2 Data types used

| Type | Meaning | Example |
|---|---|---|
| `SERIAL` | Auto-increasing integer (1, 2, 3...) | `employee_id SERIAL` |
| `INT` | Whole number | `salary INT` |
| `NUMERIC(10,2)` | Exact decimal. 10 digits total, 2 after the point | `price NUMERIC(10,2)` |
| `VARCHAR(n)` | Text with a maximum length | `first_name VARCHAR(50)` |
| `TEXT` | Text with no fixed limit | `bio TEXT` |
| `BOOLEAN` | TRUE or FALSE | `is_active BOOLEAN` |
| `DATE` | Date only | `hire_date DATE` |
| `TIMESTAMP` | Date and time | `last_login TIMESTAMP` |

### 2.3 Constraints (rules on a column)

| Constraint | What it does | Example |
|---|---|---|
| `PRIMARY KEY` | Unique + NOT NULL. Identifies each row. Only one per table | `employee_id SERIAL PRIMARY KEY` |
| `FOREIGN KEY` / `REFERENCES` | Links a column to the primary key of another table | `department_id INT REFERENCES departments(department_id)` |
| `NOT NULL` | Value is required | `first_name VARCHAR(50) NOT NULL` |
| `UNIQUE` | No duplicate values allowed | `email VARCHAR(150) UNIQUE` |
| `CHECK` | Value must pass a condition | `CHECK (salary > 0)` |
| `DEFAULT` | Value used when none is given | `is_active BOOLEAN DEFAULT TRUE` |

**Important wording (interview safe):**
- `SERIAL` only gives **auto-increment numbers**. It is the `PRIMARY KEY` that makes the column **unique and NOT NULL**.
- A table can have **one** primary key but **many** UNIQUE columns.
- A foreign key must match an existing value in the parent table (or be NULL).

### 2.4 Self-reference (table pointing to itself)
`employess.manager_id` points to `employess.employee_id`. A manager is also an employee.
`customers.referred_by` points to `customers.customer_id`.

```sql
manager_id INT REFERENCES employess(employee_id)  -- NULL means no manager
```

### 2.5 ON DELETE CASCADE
If the **parent** row is deleted, the **child** rows are deleted automatically.

```sql
order_id INT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE
-- delete order 1 -> its rows in order_items are deleted too
```

Without CASCADE, deleting a parent row that still has child rows gives an error.

### 2.6 ALTER TABLE
Changes a table that already exists.

```sql
ALTER TABLE employess ADD COLUMN internal_note VARCHAR(50) NOT NULL DEFAULT 'N/A';  -- add column
ALTER TABLE employess RENAME COLUMN internal_note TO hr_note;                       -- rename column
ALTER TABLE employess DROP COLUMN hr_note;                                          -- delete column
```

> Adding a `NOT NULL` column to a table that already has rows needs a `DEFAULT`. Otherwise it fails.

### 2.7 Other DDL commands (very common in interviews)

| Command | What it does |
|---|---|
| `DROP TABLE t` | Deletes the table and its structure completely |
| `TRUNCATE TABLE t` | Removes **all rows** quickly, keeps the table structure |
| `CREATE DATABASE demo` | Creates a new database |
| `SELECT current_database()` | Shows which database I am in |
| `SELECT datname FROM pg_database` | Lists all databases |

---

## 3. DML - Data Manipulation Language

DML changes the **rows (data)**.

### 3.1 INSERT
Adds new rows.

```sql
INSERT INTO products (category_id, product_name, price, stock_quantity)
VALUES (1, 'Laptop', 85000.00, 15);        -- one row

INSERT INTO categories (category_name, description)
VALUES ('Books', 'Educational books'),     -- many rows in one query
       ('Sports', 'Sports items');
```

Columns I skip get their `DEFAULT` value (or NULL if there is no default).

### 3.2 UPDATE
Changes existing rows.

```sql
UPDATE products SET stock_quantity = 34 WHERE product_id = 1;  -- one row
UPDATE products SET price = price + 200;                        -- ALL rows (no WHERE)
```

**Warning:** `UPDATE` without `WHERE` changes **every** row.

### 3.3 CASE inside UPDATE
Different value for different rows in one query.

```sql
UPDATE orders
SET employee_id = CASE
        WHEN order_id = 2 THEN 1
        WHEN order_id = 4 THEN 2
    END
WHERE order_id IN (2, 4);   -- WHERE keeps other rows safe from becoming NULL
```

### 3.4 DELETE
Removes rows.

```sql
DELETE FROM departments WHERE department_id = 3;  -- one row
DELETE FROM departments;                           -- ALL rows (table stays)
```

**Warning:** `DELETE` without `WHERE` removes every row.

### 3.5 DELETE vs TRUNCATE vs DROP (top interview question)

| | DELETE | TRUNCATE | DROP |
|---|---|---|---|
| Type | DML | DDL | DDL |
| Removes | Selected or all rows | All rows | Whole table |
| `WHERE` allowed | Yes | No | No |
| Table structure | Stays | Stays | Removed |

---

## 4. DQL - Data Query Language

`SELECT` reads data. It does not change anything.

### 4.1 Basic SELECT, AS, DISTINCT

```sql
SELECT * FROM products;                                  -- all columns
SELECT product_id, product_name AS p_name FROM products; -- AS gives a temporary name
SELECT DISTINCT country FROM customers;                  -- unique values only
```

### 4.2 WHERE (filter rows)

```sql
SELECT * FROM products WHERE price >= 50000;
```

### 4.3 AND, OR, NOT

```sql
WHERE stock_quantity > 0 AND price > 3000      -- both must be true
WHERE stock_quantity < 5 OR price < 3000       -- any one is enough
WHERE NOT is_active                            -- reverse the condition
```

### 4.4 BETWEEN (range, both ends included)

```sql
WHERE price BETWEEN 3000 AND 50000   -- same as price >= 3000 AND price <= 50000
```

> Note: the file's first version used `>` and `<`, which **excludes** 3000 and 50000. `BETWEEN` **includes** them, so the two are not exactly the same.

### 4.5 IN (match any value in a list)

```sql
WHERE category_id IN (1, 3, 5)   -- shorter than many OR conditions
```

### 4.6 LIKE (pattern search)

| Pattern | Meaning |
|---|---|
| `'wireless%'` | Starts with wireless |
| `'%wireless'` | Ends with wireless |
| `'%wireless%'` | Contains wireless |
| `'_a%'` | Second letter is a (`_` = exactly one character) |

```sql
SELECT * FROM products WHERE product_name LIKE 'wireless%';
```

In PostgreSQL, `LIKE` is **case-sensitive**. Use `ILIKE` for case-insensitive search.

### 4.7 IS NULL / IS NOT NULL
NULL means "no value / unknown". It is **not** zero and **not** an empty string.

```sql
SELECT * FROM customers WHERE phone IS NULL;   -- correct
-- WHERE phone = NULL   -> WRONG, never returns rows
```

### 4.8 COALESCE (replace NULL)
Returns the first value that is not NULL.

```sql
SELECT first_name, COALESCE(phone, 'Number Unavailable') AS phone FROM customers;
```

### 4.9 ORDER BY, LIMIT, OFFSET

```sql
SELECT * FROM products ORDER BY price ASC;             -- low to high (ASC is default)
SELECT * FROM products ORDER BY price DESC LIMIT 5;    -- top 5 most expensive
SELECT * FROM products ORDER BY category_id, price;     -- sort by 2 columns
SELECT * FROM products ORDER BY product_id LIMIT 3 OFFSET 3;  -- pagination (skip 3, take 3)
```

- `LIMIT` = how many rows to return.
- `OFFSET` = how many rows to skip first.
- Always use `ORDER BY` with `LIMIT/OFFSET`, otherwise the row order is not guaranteed.

### 4.10 SQL execution order (logical)
`FROM` -> `JOIN` -> `WHERE` -> `GROUP BY` -> `HAVING` -> `SELECT` -> `DISTINCT` -> `ORDER BY` -> `LIMIT`

Because of this, a column alias made in `SELECT` cannot be used in `WHERE`.

---

## 5. Aggregation

*(Practice file was empty - standard notes.)*

Aggregate functions take many rows and return **one value**.

| Function | Meaning |
|---|---|
| `COUNT(*)` | Counts all rows |
| `COUNT(column)` | Counts rows where the column is **not NULL** |
| `SUM(column)` | Total |
| `AVG(column)` | Average |
| `MIN(column)` / `MAX(column)` | Smallest / largest |

```sql
SELECT COUNT(*) FROM products;                       -- total products
SELECT AVG(price) FROM products;                     -- average price
```

### GROUP BY
Makes groups, then applies the aggregate to each group.

```sql
SELECT category_id, COUNT(*) AS total_products
FROM products
GROUP BY category_id;   -- one result row per category
```

Rule: every non-aggregated column in `SELECT` must be in `GROUP BY`.

### HAVING
Filters **groups** after `GROUP BY`.

```sql
SELECT category_id, COUNT(*) AS total_products
FROM products
GROUP BY category_id
HAVING COUNT(*) > 1;   -- keep only groups with more than 1 product
```

### WHERE vs HAVING

| WHERE | HAVING |
|---|---|
| Filters **rows** before grouping | Filters **groups** after grouping |
| Cannot use aggregate functions | Can use aggregate functions |

---

## 6. JOINs

A JOIN combines rows from two or more tables using a related column. `ON` defines how rows match.
Plain `JOIN` means `INNER JOIN`.

### 6.1 Types

| Join | Returns |
|---|---|
| `INNER JOIN` | Only rows that match in **both** tables |
| `LEFT JOIN` | **All** rows from the left table + matching rows from the right (NULL if no match) |
| `RIGHT JOIN` | **All** rows from the right table + matching rows from the left (NULL if no match) |
| `FULL OUTER JOIN` | All rows from both tables. NULL where there is no match |
| `CROSS JOIN` | Every row of table A with every row of table B (no `ON`) |
| Self join | A table joined with itself (using aliases) |

### 6.2 INNER JOIN

```sql
SELECT o.order_id, o.status, e.first_name, e.email
FROM orders AS o                                   -- alias o
INNER JOIN employess AS e ON o.employee_id = e.employee_id;  -- only orders that have an employee
```

If I do not select any column of a table, its data does not show in the output.

### 6.3 LEFT JOIN
All orders, with employee details if present, empty if the order came directly from the customer.

```sql
SELECT *
FROM orders AS o
LEFT JOIN employess AS e ON o.employee_id = e.employee_id;
```

### 6.4 RIGHT JOIN and FULL OUTER JOIN

```sql
SELECT * FROM orders AS o RIGHT JOIN employess AS e ON o.employee_id = e.employee_id;      -- all employees
SELECT * FROM orders AS o FULL OUTER JOIN employess AS e ON o.employee_id = e.employee_id; -- everything
```

### 6.5 CROSS JOIN

```sql
SELECT * FROM departments CROSS JOIN categories;  -- 3 x 8 = 24 rows
```

Rows = rows in A x rows in B.

### 6.6 Joining many tables
Orders with items, products, categories and customers.

```sql
SELECT o.order_id, p.product_name, c.category_name, cu.first_name
FROM orders AS o
LEFT JOIN order_items AS oi ON oi.order_id = o.order_id
LEFT JOIN products   AS p  ON p.product_id = oi.product_id
LEFT JOIN categories AS c  ON c.category_id = p.category_id
LEFT JOIN customers  AS cu ON cu.customer_id = o.customer_id;
```

### 6.7 Self JOIN
Employees with their manager's name.

```sql
SELECT emp.first_name, emp.last_name,
       m.first_name AS manager_first, m.last_name AS manager_last
FROM employess AS emp
LEFT JOIN employess AS m ON emp.manager_id = m.employee_id;  -- LEFT keeps employees without a manager
```

### 6.8 Anti join pattern ("rows with NO match")
**Customers who never placed an order:**

```sql
SELECT c.first_name, c.email
FROM customers AS c
LEFT JOIN orders AS o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;   -- NULL on the right side = no matching order
```

**Orders that have no payment record:**

```sql
SELECT o.*
FROM orders AS o
LEFT JOIN payments AS p ON o.order_id = p.order_id
WHERE p.payment_id IS NULL;
```

---

## 7. Subqueries

*(Practice file was empty - standard notes.)*

A subquery is a query inside another query, written in `( )`.

| Type | Example idea |
|---|---|
| Scalar (returns 1 value) | Products priced above the average |
| Multi-row with `IN` | Customers who have orders |
| `EXISTS` | Is there at least one matching row? |
| In `FROM` (derived table) | Use a result as a temporary table (needs an alias) |

```sql
-- Scalar subquery: products more expensive than average
SELECT product_name, price
FROM products
WHERE price > (SELECT AVG(price) FROM products);

-- IN subquery: customers who placed at least one order
SELECT first_name FROM customers
WHERE customer_id IN (SELECT customer_id FROM orders);

-- EXISTS: same idea, often faster on big data
SELECT first_name FROM customers c
WHERE EXISTS (SELECT 1 FROM orders o WHERE o.customer_id = c.customer_id);

-- NOT IN / NOT EXISTS: customers with NO orders
SELECT first_name FROM customers c
WHERE NOT EXISTS (SELECT 1 FROM orders o WHERE o.customer_id = c.customer_id);
```

Tip: `NOT IN` returns nothing if the subquery list contains a NULL. `NOT EXISTS` is safer.

---

## 8. UNION

*(Practice file was empty - standard notes.)*

Combines the results of two or more `SELECT` queries **vertically** (one below the other).

| Command | Meaning |
|---|---|
| `UNION` | Combines and **removes duplicates** |
| `UNION ALL` | Combines and **keeps duplicates** (faster) |
| `INTERSECT` | Only rows present in both queries |
| `EXCEPT` | Rows in the first query but not in the second |

```sql
SELECT first_name, email FROM customers
UNION                                   -- duplicates removed
SELECT first_name, email FROM employess;
```

Rules: same number of columns, compatible data types, same column order. Column names come from the first query.

**JOIN vs UNION:** JOIN adds columns side by side. UNION stacks rows on top of each other.

---

## 9. Window Functions

*(Practice file was empty - standard notes.)*

A window function calculates across a set of related rows **without collapsing them** into one row (unlike `GROUP BY`).
Syntax: `function() OVER (PARTITION BY ... ORDER BY ...)`

| Function | What it does |
|---|---|
| `ROW_NUMBER()` | Unique number per row (1, 2, 3, 4) |
| `RANK()` | Same rank for ties, then skips numbers (1, 2, 2, 4) |
| `DENSE_RANK()` | Same rank for ties, no skipping (1, 2, 2, 3) |
| `LAG(col)` / `LEAD(col)` | Value from the previous / next row |
| `SUM() OVER` | Running total or group total, rows stay |

```sql
-- Rank products by price inside each category
SELECT product_name, category_id, price,
       RANK() OVER (PARTITION BY category_id ORDER BY price DESC) AS price_rank
FROM products;

-- Running total of payments by date
SELECT payment_date, amount,
       SUM(amount) OVER (ORDER BY payment_date) AS running_total
FROM payments;
```

- `PARTITION BY` = split rows into groups (like GROUP BY, but rows are kept).
- `ORDER BY` inside `OVER` = order within each group.

---

## 10. Interview Answer Cheat Sheet

Short, correct one-line answers.

| Question | Safe answer |
|---|---|
| What is a primary key? | A column (or columns) that uniquely identifies each row. It cannot be NULL or duplicate. One per table. |
| What is a foreign key? | A column that refers to the primary key of another table to keep the link valid. |
| Primary key vs unique key? | Both are unique. Primary key cannot be NULL and there is only one per table. A table can have many unique keys. |
| What does SERIAL do? | Creates an auto-incrementing integer column. |
| DELETE vs TRUNCATE vs DROP? | DELETE removes rows (with WHERE). TRUNCATE removes all rows, keeps the table. DROP removes the whole table. |
| WHERE vs HAVING? | WHERE filters rows before grouping. HAVING filters groups after grouping. |
| INNER vs LEFT JOIN? | INNER returns only matching rows. LEFT returns all left rows, with NULL where the right side has no match. |
| UNION vs UNION ALL? | UNION removes duplicates. UNION ALL keeps them. |
| JOIN vs UNION? | JOIN combines columns side by side. UNION stacks rows. |
| COUNT(*) vs COUNT(column)? | COUNT(*) counts all rows. COUNT(column) skips NULLs. |
| What is NULL? | A missing or unknown value. Check it with IS NULL, not `= NULL`. |
| RANK vs DENSE_RANK? | RANK skips numbers after ties. DENSE_RANK does not. |
| What is ON DELETE CASCADE? | When a parent row is deleted, its child rows are deleted automatically. |
| What is a self join? | Joining a table with itself using aliases, for example employee and manager. |
| What is COALESCE? | Returns the first non-NULL value from a list. |
| BETWEEN inclusive? | Yes, both ends are included. |
| LIKE vs ILIKE? | LIKE is case-sensitive in PostgreSQL. ILIKE ignores case. |
| What is a constraint? | A rule on a column to keep data valid (NOT NULL, UNIQUE, CHECK, etc.). |

---

## 11. Mistakes Found in My Practice Files

Check these before the interview, so I do not repeat them in answers.

1. **Comment on `SERIAL`** says it makes values unique and not null. Correct: `SERIAL` = auto-increment. `PRIMARY KEY` gives unique + not null.
2. **`JOIN employess ON employess = orders`** in `join.sql` is invalid. Correct: `ON e.employee_id = o.employee_id`.
3. **"Orders not paid" query** uses `LEFT JOIN ... WHERE p.status IN ('failed','refund')`. That finds orders with failed or refunded payments, not orders without any payment. For no payment at all use `WHERE p.payment_id IS NULL`.
4. **"Customers with no order" query** uses `WHERE status IS NULL`. Better to check the key: `WHERE o.order_id IS NULL`. It also avoids confusion with the `status` column.
5. **`ALTER TABLE student ADD COLUMN gardene ... NOT NULL`** (no default) fails if the table already has rows. Add a `DEFAULT`. Also the name is probably meant to be `grade`.
6. **`revision.sql`**: `SELECT * from classes` is missing a semicolon before `CREATE TABLE student`, and the `INSERT INTO classes` has none either. Always end statements with `;`.
7. **`UPDATE products SET is_active = FALSE;`** and **`DELETE FROM departments;`** have no `WHERE`, so they affect all rows. Fine for practice, dangerous on real data.
8. **`classes.Classes_name VARCHAR(10)`** stores the numbers 8 to 12 as text. A number type or a clear text label would be cleaner.
9. **`student.phone INT`** is a bad type for phone numbers (leading zeros are lost, and big numbers overflow). Use `VARCHAR`.
10. **Table name typo** `employess` should be `employees`.

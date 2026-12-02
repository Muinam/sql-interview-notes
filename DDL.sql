-- CREATE TABLE departments (
--     department_id SERIAL PRIMARY KEY,
--     --SERIAL is use to auto/unique number assign, valus cannot be Null and ir must be unique
--     department_name VARCHAR(50) NOT NULL
-- );
-- INSERT INTO departments(department_name)
-- VALUES
-- ('Sales'),('Support'),('Warehouse');
-- SELECT * FROM departments;
CREATE TABLE employess(
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(20),
    bio TEXT,
    job_title VARCHAR(50) NOT NULL,
    salary INT NOT NULL CHECK (salary > 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    hire_date DATE NOT NULL,
    last_login TIMESTAMP,
    employee_status VARCHAR(20) NOT NULL DEFAULT 'active' CHECK(
        employee_status IN ('active', 'on_leave', 'terminated')
    ),
    created_at TIMESTAMP NOT NULL DEFAULT now(),
    department_id INT REFERENCES departments(department_id),
    --First department_id refer to foreign key and second departemnt_id refer to column in departments table
    manager_id INT REFERENCES employess(employee_id)
);
-- Insert the data in database
INSERT INTO employess (
        first_name,
        last_name,
        email,
        phone,
        bio,
        job_title,
        salary,
        is_active,
        hire_date,
        last_login,
        employee_status,
        department_id,
        manager_id
    )
VALUES(
        'Ali',
        'Khan',
        'ali@gmail.com',
        '03001234567',
        'Software developer',
        'Senior Developer',
        120000,
        TRUE,
        '2023-01-15',
        '2026-11-20 10:30:00',
        'active',
        1,
        NULL
    ),
    (
        'Ahmed',
        'Raza',
        'ahmed@gmail.com',
        '03011234567',
        'Backend developer',
        'Backend Developer',
        90000,
        TRUE,
        '2023-06-10',
        '2026-11-21 09:15:00',
        'active',
        1,
        1
    ),
    (
        'Sara',
        'Malik',
        'sara@gmail.com',
        '03021234567',
        'HR specialist',
        'HR Manager',
        110000,
        TRUE,
        '2022-03-20',
        '2026-11-19 11:00:00',
        'active',
        2,
        NULL
    ),
    (
        'Usman',
        'Ali',
        'usman@gmail.com',
        '03031234567',
        'Database administrator',
        'DB Administrator',
        100000,
        TRUE,
        '2024-02-01',
        '2026-11-18 14:20:00',
        'on_leave',
        1,
        1
    ),
    (
        'Ayesha',
        'Noor',
        'ayesha@gmail.com',
        '03041234567',
        'Financial analyst',
        'Accountant',
        85000,
        TRUE,
        '2024-05-15',
        '2026-11-21 16:45:00',
        'active',
        3,
        NULL
    ),
    (
        'Hamza',
        'Sheikh',
        'hamza@gmail.com',
        '03051234567',
        'Junior developer',
        'Junior Developer',
        60000,
        TRUE,
        '2025-01-10',
        NULL,
        'active',
        1,
        1
    );
SELECT *
FROM employess;
INSERT INTO employess (
        first_name,
        last_name,
        email,
        phone,
        job_title,
        salary,
        hire_date,
        last_login,
        employee_status,
        department_id,
        manager_id
    )
VALUES(
        'Ali',
        'Khan',
        'khan@gmail.com',
        '03001234567',
        'Senior Developer',
        120000,
        '2023-01-15',
        '2026-11-20 10:30:00',
        'active',
        2,
        1
    )
SELECT *
from employess -- Add the column in table that already exsits
    -- add, rename, delete column using alter
ALTER TABLE employess
ADD COLUMN internal_note VARCHAR(50) NOT NULL DEFAULT 'N/A';
SELECT *
FROM employess;
ALTER TABLE employess -- rename the column name
    RENAME COLUMN internal_note TO hr_note;
SELECT *
FROM employess;
ALTER TABLE employess DROP COLUMN hr_note;
--Column delete krna ka liya drop column
SELECT *
FROM employess;
-- Categories Table
CREATE TABLE categories(
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL UNIQUE,
    description TEXT
);
INSERT INTO categories (category_name, description)
VALUES (
        'Electronics',
        'Electronic devices and accessories'
    ),
    ('Clothing', 'Men and women clothing'),
    ('Books', 'Educational and general books'),
    ('Furniture', 'Home and office furniture'),
    ('Sports', 'Sports equipment and accessories'),
    ('Groceries', 'Daily food and grocery items'),
    ('Beauty', 'Beauty and skincare products'),
    ('Accessories', 'Personal accessories');
-- Products Table
CREATE TABLE products(
    product_id SERIAL PRIMARY KEY,
    category_id INT NOT NULL REFERENCES categories(category_id),
    product_name VARCHAR(50) NOT NULL,
    price NUMERIC(10, 2) NOT NULL CHECK (price > 0),
    stock_quantity INT NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at DATE NOT NULL DEFAULT CURRENT_DATE
);
INSERT INTO products (
        category_id,
        product_name,
        price,
        stock_quantity
    )
VALUES (1, 'Laptop', 85000.00, 15),
    (1, 'Smartphone', 55000.00, 25),
    (2, 'T Shirt', 1500.00, 100),
    (3, 'Python Book', 2500.00, 30),
    (4, 'Office Chair', 12000.00, 10),
    (5, 'Football', 3500.00, 40),
    (6, 'Cooking Oil', 650.00, 80),
    (7, 'Face Wash', 900.00, 50);
-- Cuattomers Table
CREATE TABLE customers(
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(50) NOT Null UNIQUE,
    phone VARCHAR(50),
    city VARCHAR(50),
    country VARCHAR(50) NOT NULL DEFAULT 'USA',
    signup_date DATE NOT NULL DEFAULT CURRENT_DATE,
    loyalty_points INT NOT NULL DEFAULT 0,
    referred_by INT REFERENCES customers(customer_id)
);
INSERT INTO customers (
        first_name,
        last_name,
        email,
        phone,
        city,
        country,
        loyalty_points,
        referred_by
    )
VALUES (
        'Ali',
        'Khan',
        'ali@gmail.com',
        '03001234567',
        'Lahore',
        'Pakistan',
        120,
        NULL
    ),
    (
        'Ahmed',
        'Raza',
        'ahmed@gmail.com',
        '03011234567',
        'Karachi',
        'Pakistan',
        80,
        1
    ),
    (
        'Sara',
        'Malik',
        'sara@gmail.com',
        '03021234567',
        'Islamabad',
        'Pakistan',
        200,
        1
    ),
    (
        'Ayesha',
        'Noor',
        'ayesha@gmail.com',
        '03031234567',
        'Faisalabad',
        'Pakistan',
        50,
        2
    ),
    (
        'Usman',
        'Ali',
        'usman@gmail.com',
        '03041234567',
        'Multan',
        'Pakistan',
        300,
        NULL
    ),
    (
        'Hamza',
        'Sheikh',
        'hamza@gmail.com',
        '03051234567',
        'Lahore',
        'Pakistan',
        150,
        3
    ),
    (
        'John',
        'Smith',
        'john@gmail.com',
        '1234567890',
        'New York',
        'USA',
        90,
        NULL
    ),
    (
        'David',
        'Wilson',
        'david@gmail.com',
        '9876543210',
        'London',
        'UK',
        180,
        5
    );
-- Order table
CREATE TABLE orders(
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(customer_id),
    employee_id INT REFERENCES employess(employee_id),
    order_date DATE NOT NULL DEFAULT CURRENT_DATE,
    status VARCHAR(20) NOT NULL DEFAULT 'pending' CHECK(
        status IN (
            'pending',
            'processing',
            'completed',
            'cancelled'
        )
    ),
    shipping_city VARCHAR(50),
    notes TEXT
);
INSERT INTO orders (
        customer_id,
        employee_id,
        order_date,
        status,
        shipping_city,
        notes
    )
VALUES (
        1,
        NULL,
        '2026-01-10',
        'completed',
        'Lahore',
        'Delivered successfully'
    ),
    (
        2,
        NULL,
        '2026-01-12',
        'processing',
        'Karachi',
        'Order is being processed'
    ),
    (
        3,
        NULL,
        '2026-01-15',
        'completed',
        'Islamabad',
        'Customer requested fast delivery'
    ),
    (
        4,
        NULL,
        '2026-02-01',
        'pending',
        'Faisalabad',
        'Waiting for confirmation'
    ),
    (
        5,
        NULL,
        '2026-02-05',
        'cancelled',
        'Multan',
        'Customer cancelled order'
    ),
    (
        6,
        NULL,
        '2026-02-10',
        'completed',
        'Lahore',
        'Delivered successfully'
    ),
    (
        7,
        NULL,
        '2026-02-15',
        'processing',
        'New York',
        'International shipment'
    ),
    (
        8,
        NULL,
        '2026-02-20',
        'pending',
        'London',
        'Payment confirmation pending'
    );
-- Order Items Multipe Items in one Order
CREATE TABLE order_items(
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    -- order table parent h jis ma multople item ka ake number pr oder place ho ga (ON DELETE CASCADE is liya use hota agar parent sa order delete ho gya to child sa bhi order delete karo)
    product_id INT NOT NULL REFERENCES products(product_id),
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price > 0)
);
INSERT INTO order_items (
        order_id,
        product_id,
        quantity,
        unit_price
    )
VALUES (1, 1, 1, 85000.00),
    (1, 3, 2, 1500.00),
    (2, 2, 1, 55000.00),
    (2, 4, 2, 2500.00),
    (3, 5, 1, 12000.00),
    (4, 6, 2, 3500.00),
    (5, 7, 5, 650.00),
    (6, 8, 2, 900.00);
-- Payments table
CREATE TABLE payments(
    payment_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    payment_date DATE NOT NULL,
    amount NUMERIC(10, 2) NOT NULL CHECK(amount > 0),
    payment_method VARCHAR(20) NOT NULL CHECK(payment_method IN ('credit_card', 'debit_card')),
    status VARCHAR(50) NOT NULL DEFAULT 'success' CHECK(status IN ('success', 'failed', 'refund'))
);
INSERT INTO payments (
        order_id,
        payment_date,
        amount,
        payment_method,
        status
    )
VALUES (
        1,
        '2026-01-10',
        88000.00,
        'credit_card',
        'success'
    ),
    (
        2,
        '2026-01-12',
        60000.00,
        'debit_card',
        'success'
    ),
    (
        3,
        '2026-01-15',
        12000.00,
        'credit_card',
        'success'
    ),
    (4, '2026-02-01', 7000.00, 'debit_card', 'failed'),
    (
        5,
        '2026-02-05',
        3250.00,
        'credit_card',
        'refund'
    ),
    (
        6,
        '2026-02-10',
        1800.00,
        'debit_card',
        'success'
    ),
    (
        7,
        '2026-02-15',
        85000.00,
        'credit_card',
        'success'
    ),
    (
        8,
        '2026-02-20',
        55000.00,
        'debit_card',
        'failed'
    );
-- verify all table data insert or not
SELECT *
FROM categories;
SELECT *
FROM products;
SELECT *
FROM customers;
SELECT *
FROM orders;
SELECT *
FROM order_items;
SELECT *
FROM payments;
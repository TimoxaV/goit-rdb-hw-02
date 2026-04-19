use my_app_db;

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    address VARCHAR(255)
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    product_name VARCHAR(100)
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    order_number INT,
    customer_id BIGINT UNSIGNED REFERENCES customers(id),
    order_date DATE
);

CREATE TABLE order_details (
    order_id BIGINT UNSIGNED REFERENCES orders(id),
    product_id BIGINT UNSIGNED REFERENCES products(id),
    quantity INT,
    PRIMARY KEY (order_id, product_id)
);

INSERT INTO customers (name, address) VALUES ('Мельник', 'Хрещатик 1'), ('Шевченко', 'Басейна 2'), ('Коваленко', 'Комп’ютерна 3');
INSERT INTO products (product_name) VALUES ('Лептоп'), ('Мишка'), ('Принтер');
INSERT INTO orders (order_number, customer_id, order_date) VALUES (101, 1, '2023-03-15'), (102, 2, '2023-03-16'), (103, 3, '2023-03-17');
INSERT INTO order_details (order_id, product_id, quantity) VALUES (1, 1, 3), (1, 2, 2), (2, 3, 1), (3, 2, 4);

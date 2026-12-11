INSERT INTO customers (customer_name, customer_email, customer_address)
VALUES ('John Doe', 'john@example.com', 'Sample Address');

INSERT INTO orders (customer_id) VALUES (1);

INSERT INTO order_items (order_id, product_name, quantity, price)
VALUES (1, 'Keyboard', 2, 450.00),
       (1, 'Mouse', 1, 250.00);

USE ecommerce_portfolio;

INSERT INTO Categories(category_name, description) VALUES 
('Laptops', 'High performance computing and ultra-books'),
('Smartphones', 'Mobile communication devices'),
('Audio', 'Headphones, earbuds, and speakers'),
('Accessories', 'Chargers, gaming peripherals, and cables');

INSERT INTO Customers(first_name, last_name, email, registration_date) VALUES
('Prasad', 'Mote', 'prasad@gmail.com', '2023-11-19'),
('Snehal', 'Mote', 'snehal@gmail.com', '2023-03-22'),
('Ishita', 'Mote', 'ishita@gmail.com', '2023-06-10'),
('Prashnat', 'Narale', 'prashant@gmail.com', '2023-08-05');

INSERT INTO Products(category_id, name, brand, price, stock_quantity) VALUES
(1, 'Macbook air m2', 'Apple', 1199.0, 20),
(1, 'ThinkPad X1 Carbon', 'Lenovo', 1499.00, 25),
(2, 'iphone 15 pro', 'Apple', 999.00, 40),
(2, 'Oppo F23 5G', 'Oppo', 299.00, 35),
(3, 'Sony WH-1000XM5', 'Sony', 349.00, 50),
(4, 'Free Fire Max Gaming Triggers', 'KMD', 15.00, 100),
(4, 'Logitech MX Master 3S', 'Logitech', 99.00, 80);

INSERT INTO Orders (customer_id, order_date, status, total_amount) VALUES
(1, '2024-02-10 10:30:00', 'Delivered', 1214.00),
(2, '2024-02-12 14:15:00', 'Delivered', 1348.00),
(3, '2024-02-15 09:45:00', 'Shipped', 1499.00),
(4, '2024-02-18 16:20:00', 'Pending', 99.00),
(1, '2024-02-20 11:00:00', 'Delivered', 299.00);

INSERT INTO Order_Items (order_id, product_id, quantity, price_at_purchase) VALUES
(1, 1, 1, 1199.00),
(1, 6, 1, 15.00);

INSERT INTO Order_Items (order_id, product_id, quantity, price_at_purchase) VALUES
(2, 3, 1, 999.00),
(2, 5, 1, 349.00);

INSERT INTO Order_Items (order_id, product_id, quantity, price_at_purchase) VALUES
(3, 2, 1, 1499.00);

INSERT INTO Order_Items (order_id, product_id, quantity, price_at_purchase) VALUES
(4, 7, 1, 99.00);

INSERT INTO Order_Items (order_id, product_id, quantity, price_at_purchase) VALUES
(5, 4, 1, 299.00);

INSERT INTO Payments (order_id, payment_date, payment_method, amount, payment_status) VALUES
(1, '2024-02-10 10:35:00', 'Credit Card', 1214.00, 'Success'),
(2, '2024-02-12 14:20:00', 'UPI', 1348.00, 'Success'),
(3, '2024-02-15 09:50:00', 'Debit Card', 1499.00, 'Success'),
(4, '2024-02-18 16:25:00', 'UPI', 99.00, 'Pending'),
(5, '2024-02-20 11:05:00', 'Credit Card', 299.00, 'Success');


-- ============================================
-- Project: Food Delivery Management System
-- Database: MySQL
-- ============================================

-- 1. Create and select the database
CREATE DATABASE food_delivery;
USE food_delivery;


-- 2. Create Customers table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE,
    address VARCHAR(255) NOT NULL,
    city VARCHAR(50),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);


-- 3. Create Restaurants table
CREATE TABLE restaurants (
    restaurant_id INT PRIMARY KEY AUTO_INCREMENT,
    restaurant_name VARCHAR(100) NOT NULL,
    cuisine_type VARCHAR(50),
    phone VARCHAR(15) UNIQUE,
    city VARCHAR(50),
    rating DECIMAL(2,1) DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE
);


-- 4. Create Menu table
CREATE TABLE menu (
    menu_id INT PRIMARY KEY AUTO_INCREMENT,
    restaurant_id INT,
    item_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2) NOT NULL,
    is_available BOOLEAN DEFAULT TRUE,

    FOREIGN KEY (restaurant_id)
        REFERENCES restaurants(restaurant_id),

    CHECK (price > 0)
);


-- 5. Create Delivery Partners table
CREATE TABLE delivery_partners (
    partner_id INT PRIMARY KEY AUTO_INCREMENT,
    partner_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL,
    vehicle_type VARCHAR(50),
    city VARCHAR(50),
    partner_status VARCHAR(20) DEFAULT 'Available'
);


-- 6. Create Orders table
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    restaurant_id INT NOT NULL,
    partner_id INT,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(30) DEFAULT 'Placed',
    delivery_address VARCHAR(255) NOT NULL,
    total_amount DECIMAL(10,2) DEFAULT 0,

    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),

    FOREIGN KEY (restaurant_id)
        REFERENCES restaurants(restaurant_id),

    FOREIGN KEY (partner_id)
        REFERENCES delivery_partners(partner_id)
);


-- 7. Create Order Items table
CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    menu_id INT NOT NULL,
    quantity INT NOT NULL,
    item_price DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (order_id)
        REFERENCES orders(order_id),

    FOREIGN KEY (menu_id)
        REFERENCES menu(menu_id),

    CHECK (quantity > 0)
);


-- 8. Create Payments table
CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT UNIQUE NOT NULL,
    payment_method VARCHAR(30),
    payment_status VARCHAR(30) DEFAULT 'Pending',
    payment_date DATETIME,
    amount DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (order_id)
        REFERENCES orders(order_id)
);


-- ============================================
-- INSERT SAMPLE DATA
-- ============================================

-- 9. Insert Customers
INSERT INTO customers
(customer_name, phone, email, address, city)
VALUES
('Rahul', '9876500001', 'rahul@gmail.com', 'Madhapur', 'Hyderabad'),
('Priya', '9876500002', 'priya@gmail.com', 'Kukatpally', 'Hyderabad'),
('Kiran', '9876500003', 'kiran@gmail.com', 'Gachibowli', 'Hyderabad'),
('Sneha', '9876500004', 'sneha@gmail.com', 'Ameerpet', 'Hyderabad'),
('Arjun', '9876500005', 'arjun@gmail.com', 'Miyapur', 'Hyderabad'),
('Anjali', '9876500006', 'anjali@gmail.com', 'Kondapur', 'Hyderabad');


-- 10. Insert Restaurants
INSERT INTO restaurants
(restaurant_name, cuisine_type, phone, city, rating)
VALUES
('Spice Hub', 'Indian', '9000000001', 'Hyderabad', 4.5),
('Pizza Palace', 'Italian', '9000000002', 'Hyderabad', 4.2),
('Burger Point', 'Fast Food', '9000000003', 'Hyderabad', 4.0),
('Biryani House', 'Indian', '9000000004', 'Hyderabad', 4.7);


-- 11. Insert Menu Items
INSERT INTO menu
(restaurant_id, item_name, category, price)
VALUES
(1, 'Chicken Biryani', 'Main Course', 250),
(1, 'Paneer Biryani', 'Main Course', 200),
(1, 'Chicken 65', 'Starter', 180),
(1, 'Veg Fried Rice', 'Main Course', 150),

(2, 'Margherita Pizza', 'Pizza', 299),
(2, 'Farmhouse Pizza', 'Pizza', 399),
(2, 'Garlic Bread', 'Starter', 120),

(3, 'Chicken Burger', 'Burger', 180),
(3, 'Veg Burger', 'Burger', 120),
(3, 'French Fries', 'Sides', 100),

(4, 'Hyderabadi Chicken Biryani', 'Biryani', 280),
(4, 'Mutton Biryani', 'Biryani', 350);


-- 12. Insert Delivery Partners
INSERT INTO delivery_partners
(partner_name, phone, vehicle_type, city)
VALUES
('Ramesh', '9111111111', 'Bike', 'Hyderabad'),
('Suresh', '9222222222', 'Bike', 'Hyderabad'),
('Mahesh', '9333333333', 'Scooter', 'Hyderabad'),
('Vamsi', '9444444444', 'Bike', 'Hyderabad'),
('Naveen', '9555555555', 'Bike', 'Hyderabad');


-- 13. Insert Orders
INSERT INTO orders
(customer_id, restaurant_id, partner_id, order_status,
delivery_address, total_amount)
VALUES
(1, 1, 1, 'Delivered', 'Madhapur, Hyderabad', 430),
(2, 2, 2, 'Delivered', 'Kukatpally, Hyderabad', 419),
(3, 3, 3, 'Delivered', 'Gachibowli, Hyderabad', 280),
(1, 4, 1, 'On the way', 'Madhapur, Hyderabad', 630),
(4, 1, NULL, 'Placed', 'Ameerpet, Hyderabad', 430),
(5, 2, 4, 'Preparing', 'Miyapur, Hyderabad', 399),
(6, 3, 5, 'Cancelled', 'Kondapur, Hyderabad', 180),
(2, 1, 2, 'Delivered', 'Kukatpally, Hyderabad', 250);


-- 14. Insert Order Items
INSERT INTO order_items
(order_id, menu_id, quantity, item_price)
VALUES
(1, 1, 1, 250),
(1, 3, 1, 180),

(2, 5, 1, 299),
(2, 7, 1, 120),

(3, 8, 1, 180),
(3, 10, 1, 100),

(4, 11, 1, 280),
(4, 12, 1, 350),

(5, 1, 1, 250),
(5, 3, 1, 180),

(6, 6, 1, 399),

(7, 8, 1, 180),

(8, 1, 1, 250);


-- 15. Insert Payments
INSERT INTO payments
(order_id, payment_method, payment_status, payment_date, amount)
VALUES
(1, 'UPI', 'Paid', NOW(), 430),
(2, 'Card', 'Paid', NOW(), 419),
(3, 'Cash', 'Paid', NOW(), 280),
(4, 'UPI', 'Paid', NOW(), 630),
(5, 'UPI', 'Pending', NULL, 430),
(6, 'Card', 'Paid', NOW(), 399),
(7, 'UPI', 'Refunded', NOW(), 180),
(8, 'Cash', 'Paid', NOW(), 250);


-- ============================================
-- BASIC SQL QUERIES
-- ============================================

-- Query 1: Display all customers
SELECT * FROM customers;


-- Query 2: Display restaurants located in Hyderabad
SELECT * FROM restaurants
WHERE city = 'Hyderabad';


-- Query 3: Find menu items costing more than 200
SELECT * FROM menu
WHERE price > 200;


-- Query 4: Find the average price of all menu items
SELECT AVG(price) AS average_price
FROM menu;


-- Query 5: Find the highest-priced menu item
SELECT MAX(price) AS highest_price
FROM menu;


-- Query 6: Display customer names with their order IDs
SELECT c.customer_name, o.order_id
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id;


-- Query 7: Display customer name, restaurant name, and order amount
SELECT c.customer_name, r.restaurant_name, o.total_amount
FROM orders o
INNER JOIN customers c
ON o.customer_id = c.customer_id
INNER JOIN restaurants r
ON o.restaurant_id = r.restaurant_id;


-- Query 8: Find menu items priced above the average menu price
SELECT * FROM menu
WHERE price > (SELECT AVG(price) FROM menu);

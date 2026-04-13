-- FOOD DELIVERY ANALYTICS PROJECT

CREATE DATABASE food_delivery_db;
USE food_delivery_db;

-- Tables
CREATE TABLE Users (
    user_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE Restaurants (
    restaurant_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    user_id INT,
    restaurant_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (restaurant_id) REFERENCES Restaurants(restaurant_id)
);

CREATE TABLE Order_Items (
    item_id INT PRIMARY KEY,
    order_id INT,
    item_name VARCHAR(50),
    price DECIMAL(10,2),
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    order_id INT,
    payment_method VARCHAR(20),
    payment_status VARCHAR(20),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

-- Insert Data
INSERT INTO Users VALUES
(1, 'Ravi', 'Hyderabad'),
(2, 'Sita', 'Chennai'),
(3, 'Rahul', 'Bangalore');

INSERT INTO Restaurants VALUES
(1, 'Dominos', 'Hyderabad'),
(2, 'KFC', 'Chennai'),
(3, 'Biryani House', 'Bangalore');

INSERT INTO Orders VALUES
(101, 1, 1, '2024-01-01', 500),
(102, 2, 2, '2024-01-02', 800),
(103, 3, 3, '2024-01-03', 1200),
(104, 1, 3, '2024-01-04', 700);

INSERT INTO Order_Items VALUES
(1, 101, 'Pizza', 250, 2),
(2, 102, 'Burger', 200, 4),
(3, 103, 'Biryani', 300, 4),
(4, 104, 'Biryani', 350, 2);

INSERT INTO Payments VALUES
(1, 101, 'UPI', 'Success'),
(2, 102, 'Card', 'Success'),
(3, 103, 'Cash', 'Pending'),
(4, 104, 'UPI', 'Success');

-- Queries

SELECT u.name, COUNT(o.order_id) AS total_orders
FROM Users u
JOIN Orders o ON u.user_id = o.user_id
GROUP BY u.name;

SELECT r.name, SUM(o.total_amount) AS revenue
FROM Restaurants r
JOIN Orders o ON r.restaurant_id = o.restaurant_id
GROUP BY r.name
ORDER BY revenue DESC
LIMIT 1;

SELECT item_name, SUM(quantity) AS total_quantity
FROM Order_Items
GROUP BY item_name
ORDER BY total_quantity DESC
LIMIT 1;

SELECT u.name, SUM(o.total_amount) AS total_spent
FROM Users u
JOIN Orders o ON u.user_id = o.user_id
GROUP BY u.name;

SELECT MONTH(order_date) AS month, SUM(total_amount) AS revenue
FROM Orders
GROUP BY MONTH(order_date);

SELECT * FROM Payments
WHERE payment_status = 'Pending';

SELECT AVG(total_amount) AS avg_order_value
FROM Orders;

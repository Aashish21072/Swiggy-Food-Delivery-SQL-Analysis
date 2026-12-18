-- Educational sample database; not official Swiggy data.
-- Public copy: anonymized customer and delivery partner identity/contact fields.
-- Run once on a fresh SwiggyPortfolioDB schema. Does not drop existing data.

CREATE DATABASE IF NOT EXISTS SwiggyPortfolioDB;
USE SwiggyPortfolioDB;

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    phone_number VARCHAR(15),
    city VARCHAR(50) NOT NULL,
    address VARCHAR(255)
);

INSERT INTO Customers (name, email, phone_number, city, address)
VALUES 
('Customer 001', 'customer001@example.invalid', 'CUST-001', 'Mumbai', 'Sample address 001'),
('Customer 002', 'customer002@example.invalid', 'CUST-002', 'Delhi', 'Sample address 002'),
('Customer 003', 'customer003@example.invalid', NULL, 'Mumbai', 'Sample address 003'),
('Customer 004', 'customer004@example.invalid', 'CUST-004', 'Pune', NULL),
('Customer 005', NULL, 'CUST-005', 'Delhi', 'Sample address 005'),
('Customer 006', 'customer006@example.invalid', 'CUST-006', 'Kolkata', 'Sample address 006'),
('Customer 007', 'customer007@example.invalid', 'CUST-007', 'Chennai', 'Sample address 007'),
('Customer 008', 'customer008@example.invalid', 'CUST-008', 'Ahmedabad', NULL),
('Customer 009', NULL, 'CUST-009', 'Bangalore', 'Sample address 009'),
('Customer 010', 'customer010@example.invalid', NULL, 'Pune', 'Sample address 010'),
('Customer 011', 'customer011@example.invalid', 'CUST-011', 'Indore', 'Sample address 011'),
('Customer 012', NULL, 'CUST-012', 'Jaipur', 'Sample address 012'),
('Customer 013', 'customer013@example.invalid', 'CUST-013', 'Surat', NULL),
('Customer 014', 'customer014@example.invalid', 'CUST-014', 'Lucknow', 'Sample address 014'),
('Customer 015', 'customer015@example.invalid', NULL, 'Chennai', 'Sample address 015'),
('Customer 016', 'customer016@example.invalid', 'CUST-016', 'Bangalore', NULL),
('Customer 017', 'customer017@example.invalid', 'CUST-017', 'Noida', 'Sample address 017'),
('Customer 018', NULL, 'CUST-018', 'Delhi', 'Sample address 018'),
('Customer 019', 'customer019@example.invalid', NULL, 'Mumbai', 'Sample address 019'),
('Customer 020', 'customer020@example.invalid', 'CUST-020', 'Bhopal', NULL),
('Customer 021', 'customer021@example.invalid', 'CUST-021', 'Kolkata', 'Sample address 021'),
('Customer 022', 'customer022@example.invalid', NULL, 'Lucknow', 'Sample address 022'),
('Customer 023', 'customer023@example.invalid', 'CUST-023', 'Mumbai', 'Sample address 023'),
('Customer 024', 'customer024@example.invalid', NULL, 'Amritsar', 'Sample address 024'),
('Customer 025', 'customer025@example.invalid', 'CUST-025', 'Thane', NULL),
('Customer 026', NULL, 'CUST-026', 'Bangalore', 'Sample address 026'),
('Customer 027', 'customer027@example.invalid', 'CUST-027', 'Varanasi', 'Sample address 027'),
('Customer 028', 'customer028@example.invalid', 'CUST-028', 'Ranchi', NULL),
('Customer 029', 'customer029@example.invalid', 'CUST-029', 'Kozhikode', 'Sample address 029'),
('Customer 030', NULL, 'CUST-030', 'Gwalior', 'Sample address 030');

CREATE TABLE Restaurants (
    restaurant_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    cuisine VARCHAR(50) NOT NULL,
    rating DECIMAL(3, 2) CHECK (rating >= 1.0 AND rating <= 5.0)
);

INSERT INTO Restaurants (name, city, cuisine, rating)
VALUES 
('Spice of India', 'Mumbai', 'North Indian', 4.5),
('Tandoori Flames', 'Delhi', 'Mughlai', 4.2),
('Biryani House', 'Hyderabad', 'Hyderabadi', 4.8),
('Curry Pot', 'Bangalore', 'South Indian', 4.1),
('Taste of Punjab', 'Mumbai', 'Punjabi', NULL),
('Royal Biryani', 'Kolkata', 'Biryani', 4.7),
('Coastal Delight', 'Chennai', 'Seafood', 4.3),
('Veggie Delight', 'Pune', 'Vegetarian', 4.0),
('Gujarat Express', 'Ahmedabad', 'Gujarati', 3.9),
('Andhra Spice', 'Bangalore', 'Andhra', 4.4),
('Punjabi Tadka', 'Delhi', 'Punjabi', 4.2),
('Flavours of Bengal', 'Kolkata', 'Bengali', 4.6),
('South Treat', 'Chennai', 'South Indian', NULL),
('The Great Indian Thali', 'Mumbai', 'Thali', 4.4),
('Rajasthani Rasoi', 'Jaipur', 'Rajasthani', 4.5),
('Kerala Kitchen', 'Kochi', 'Kerala', 4.1),
('Chaat Junction', 'Delhi', 'Street Food', NULL),
('Maharashtrian Magic', 'Pune', 'Maharashtrian', 4.3),
('Awadhi Zaika', 'Lucknow', 'Awadhi', 4.6),
('Bombay Bhel', 'Mumbai', 'Street Food', 4.0),
('Saffron Spice', 'Bangalore', 'North Indian', 4.3),
('Paradise Biryani', 'Hyderabad', 'Biryani', 4.8),
('Tamil Treat', 'Chennai', 'Tamil', 4.2),
('Bengali Bhuri Bhoj', 'Kolkata', 'Bengali', NULL),
('Udupi Palace', 'Bangalore', 'South Indian', 4.4),
('Shahi Dawat', 'Delhi', 'Mughlai', 4.5),
('Marwari Bhojanalay', 'Jaipur', 'Rajasthani', 4.2),
('Fish Fry', 'Kochi', 'Seafood', 4.3),
('Thane Tadka', 'Thane', 'North Indian', 4.1),
('Lucknowi Nawabi', 'Lucknow', 'Awadhi', 4.7);

CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    restaurant_id INT,
    order_date DATETIME NOT NULL,
    total_amount DECIMAL(10, 2) NOT NULL,
    status VARCHAR(20) CHECK (status IN ('Pending', 'Processing', 'Completed', 'Cancelled')),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (restaurant_id) REFERENCES Restaurants(restaurant_id)
);

INSERT INTO Orders (customer_id, restaurant_id, order_date, status, total_amount)
VALUES 
(1, 3, '2024-08-01', 'Completed', 750.00),
(2, 5, '2024-08-02', 'Completed', 600.00),
(3, 1, '2024-08-04', 'Cancelled', 0.00),
(4, 7, '2024-08-01', 'Completed', 850.00),
(5, 2, '2024-08-03', 'Completed', 1200.00),
(1, 4, '2024-08-06', 'Processing', 500.00),
(6, 8, '2024-08-03', 'Completed', 950.00),
(7, 9, '2024-08-08', 'Completed', 700.00),
(8, 6, '2024-08-02', 'Completed', 650.00),
(9, 11, '2024-08-09', 'Cancelled', 0.00),
(10, 12, '2024-08-01', 'Completed', 900.00),
(2, 13, '2024-08-04', 'Completed', 550.00),
(3, 14, '2024-08-05', 'Completed', 750.00),
(11, 4, '2024-08-06', 'Processing', 800.00),
(12, 15, '2024-08-10', 'Completed', 1100.00),
(13, 10, '2024-08-01', 'Completed', 950.00),
(14, 7, '2024-08-11', 'Cancelled', 0.00),
(5, 3, '2024-08-04', 'Completed', 1200.00),
(15, 17, '2024-08-06', 'Completed', 1300.00),
(16, 18, '2024-08-02', 'Processing', 850.00),
(6, 19, '2024-08-09', 'Completed', 800.00),
(17, 1, '2024-08-01', 'Completed', 450.00),
(18, 3, '2024-08-05', 'Completed', 1250.00),
(19, 8, '2024-08-03', 'Cancelled', 0.00),
(7, 9, '2024-08-08', 'Completed', 900.00),
(4, 10, '2024-08-09', 'Completed', 750.00),
(2, 13, '2024-08-10', 'Completed', 950.00),
(5, 12, '2024-08-12', 'Processing', 1100.00),
(20, 4, '2024-08-03', 'Completed', 700.00),
(21, 6, '2024-08-04', 'Cancelled', 0.00),
(22, 7, '2024-08-11', 'Completed', 1250.00),
(10, 19, '2024-08-13', 'Completed', 1000.00),
(6, 1, '2024-08-14', 'Completed', 650.00),
(8, 3, '2024-08-01', 'Completed', 1150.00),
(13, 11, '2024-08-02', 'Cancelled', 0.00),
(14, 16, '2024-08-05', 'Completed', 950.00),
(18, 18, '2024-08-07', 'Processing', 1200.00),
(7, 12, '2024-08-09', 'Completed', 1050.00),
(23, 13, '2024-08-02', 'Completed', 700.00),
(3, 14, '2024-08-05', 'Completed', 850.00),
(12, 15, '2024-08-08', 'Completed', 1000.00),
(11, 4, '2024-08-11', 'Processing', 1200.00),
(5, 3, '2024-08-07', 'Completed', 950.00),
(15, 10, '2024-08-12', 'Completed', 1250.00),
(8, 16, '2024-08-03', 'Cancelled', 0.00),
(19, 19, '2024-08-15', 'Completed', 1150.00),
(20, 17, '2024-08-04', 'Processing', 850.00),
(21, 11, '2024-08-07', 'Completed', 900.00),
(22, 13, '2024-08-10', 'Completed', 750.00),
(23, 8, '2024-08-09', 'Completed', 650.00),
(18, 10, '2024-08-13', 'Completed', 1100.00),
(16, 9, '2024-08-14', 'Completed', 950.00),
(14, 12, '2024-08-01', 'Processing', 1000.00),
(15, 19, '2024-08-15', 'Completed', 1200.00);

CREATE TABLE DeliveryUpdates (
    delivery_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    status VARCHAR(20) CHECK (status IN ('Out for delivery', 'Delivered', 'Failed', 'Returned')),
    update_time DATETIME NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
    
);

INSERT INTO DeliveryUpdates (order_id, status, update_time) VALUES
(1, 'Delivered', '2024-08-01 12:30:00'),
(2, 'Out for delivery', '2024-08-02 13:15:00'),
(3, 'Failed', '2024-08-03 10:45:00'),
(4, 'Delivered', '2024-08-01 14:00:00'),
(5, 'Returned', '2024-08-03 11:30:00'),
(6, 'Out for delivery', '2024-08-04 09:30:00'),
(7, 'Delivered', '2024-08-08 15:00:00'),
(8, 'Failed', '2024-08-02 16:00:00'),
(9, 'Delivered', '2024-08-09 17:00:00'),
(10, 'Out for delivery', '2024-08-01 12:00:00'),
(11, 'Returned', '2024-08-05 13:00:00'),
(12, 'Delivered', '2024-08-07 14:00:00'),
(13, 'Failed', '2024-08-08 09:00:00'),
(14, 'Out for delivery', '2024-08-06 10:30:00'),
(15, 'Delivered', '2024-08-10 11:00:00'),
(16, 'Failed', '2024-08-02 14:30:00'),
(17, 'Delivered', '2024-08-01 15:30:00'),
(18, 'Returned', '2024-08-03 16:00:00'),
(19, 'Out for delivery', '2024-08-05 09:00:00'),
(20, 'Delivered', '2024-08-04 10:30:00'),
(21, 'Failed', '2024-08-11 11:30:00'),
(22, 'Delivered', '2024-08-12 12:00:00'),
(23, 'Out for delivery', '2024-08-13 13:00:00'),
(24, 'Returned', '2024-08-10 14:00:00'),
(25, 'Delivered', '2024-08-14 15:00:00'),
(26, 'Failed', '2024-08-09 16:00:00'),
(27, 'Out for delivery', '2024-08-07 17:00:00'),
(28, 'Returned', '2024-08-12 18:00:00'),
(29, 'Delivered', '2024-08-08 19:00:00'),
(30, 'Failed', '2024-08-11 20:00:00'),
(31, 'Delivered', '2024-08-13 21:00:00'),
(32, 'Out for delivery', '2024-08-14 22:00:00'),
(33, 'Returned', '2024-08-15 23:00:00'),
(34, 'Delivered', '2024-08-01 08:00:00'),
(35, 'Failed', '2024-08-02 09:00:00'),
(36, 'Out for delivery', '2024-08-03 10:00:00'),
(37, 'Delivered', '2024-08-04 11:00:00'),
(38, 'Returned', '2024-08-05 12:00:00'),
(39, 'Failed', '2024-08-06 13:00:00'),
(40, 'Delivered', '2024-08-07 14:00:00'),
(41, 'Out for delivery', '2024-08-08 15:00:00'),
(42, 'Returned', '2024-08-09 16:00:00'),
(43, 'Failed', '2024-08-10 17:00:00'),
(44, 'Delivered', '2024-08-11 18:00:00'),
(45, 'Out for delivery', '2024-08-12 19:00:00'),
(46, 'Returned', '2024-08-13 20:00:00'),
(47, 'Failed', '2024-08-14 21:00:00'),
(48, 'Delivered', '2024-08-15 22:00:00'),
(49, 'Out for delivery', '2024-08-16 23:00:00'),
(50, 'Returned', '2024-08-17 08:00:00');

CREATE TABLE Complaints (
    complaint_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    customer_id INT,
    complaint_text TEXT NOT NULL,
    complaint_date DATETIME NOT NULL,
    status VARCHAR(20) CHECK (status IN ('Pending', 'Resolved', 'Closed')),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

INSERT INTO Complaints (order_id, customer_id, complaint_text, complaint_date, status)
VALUES 
(3, 3, 'Order was cancelled without prior notice. Very disappointing.', '2024-08-06 14:00:00', 'Resolved'),
(7, 7, 'Delivery was quick, but the food was not hot enough.', '2024-08-11 15:00:00', 'Pending'),
(9, 9, 'Cancelled order with no explanation provided. Very disappointed.', '2024-08-13 16:00:00', 'Closed'),
(14, 14, 'Food was cold and delivery took too long.', '2024-08-18 17:00:00', 'Pending'),
(16, 16, 'Food quality was good, but delivery was delayed.', '2024-08-20 18:00:00', 'Pending'),
(18, 18, 'Food was fine, but delivery was delayed.', '2024-08-22 19:00:00', 'Resolved'),
(21, 21, 'Food was great, but delivery was delayed.', '2024-08-25 20:00:00', 'Resolved'),
(8, 8, 'Food and service were great, but packaging was not up to the mark.', '2024-08-12 12:00:00', 'Closed'),
(12, 12, 'Exceptional service and food. Will be ordering again soon.', '2024-08-16 13:00:00', 'Closed'),
(5, 5, 'Outstanding service and delicious food. Highly recommend!', '2024-08-08 11:00:00', 'Closed'),
(20, 20, 'Average food quality. Delivery was on time.', '2024-08-24 14:00:00', 'Pending'),
(11, 11, 'Quality was inconsistent this time. Not as good as before.', '2024-08-15 09:00:00', 'Resolved'),
(13, 13, 'Food was good but the delivery was slightly delayed.', '2024-08-17 10:00:00', 'Closed'),
(15, 15, 'Fantastic experience! Food was perfect and delivery was timely.', '2024-08-19 08:00:00', 'Closed'),
(19, 19, 'Excellent food and timely delivery. Highly recommended.', '2024-08-23 07:00:00', 'Closed'),
(23, 23, 'Good food and timely delivery. Will order again.', '2024-08-27 21:00:00', 'Closed');

CREATE TABLE Feedback (
    feedback_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    customer_id INT,
    rating INT CHECK (rating >= 1 AND rating <= 5),
    comments TEXT NULL,
    feedback_date DATETIME NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

INSERT INTO Feedback (order_id, customer_id, comments, rating, feedback_date)
VALUES 
(1, 1, 'Food was great, and the delivery was on time. Very satisfied!', 5, '2024-08-02'),
(2, 2, 'Good food but the delivery took longer than expected.', 4, '2024-08-05'),
(3, 3, 'Order was cancelled without prior notice. Very disappointing.', 1, '2024-08-06'),
(4, 4, 'Excellent food quality and timely delivery. Will definitely order again.', 5, '2024-08-07'),
(5, 5, 'Outstanding service and delicious food. Highly recommend!', 5, '2024-08-08'),
(6, 6, 'Food was good but the packaging was not up to the mark.', 3, '2024-08-10'),
(7, 7, 'Delivery was quick, but the food was not hot enough.', 2, '2024-08-11'),
(8, 8, 'Food and service were great. Will definitely order again!', 5, '2024-08-12'),
(9, 9, 'Cancelled order with no explanation provided. Very disappointed.', 1, '2024-08-13'),
(10, 10, 'Timely delivery and good food. Satisfied with the order.', 4, '2024-08-14'),
(11, 11, 'Quality was inconsistent this time. Not as good as before.', 3, '2024-08-15'),
(12, 12, 'Exceptional service and food. Will be ordering again soon.', 5, '2024-08-16'),
(13, 13, 'Food was good but the delivery was slightly delayed.', 4, '2024-08-17'),
(14, 14, 'Food was cold and delivery took too long.', 2, '2024-08-18'),
(15, 15, 'Fantastic experience! Food was perfect and delivery was timely.', 5, '2024-08-19'),
(16, 16, 'Food quality was good, but delivery was delayed.', 3, '2024-08-20'),
(17, 17, 'Very satisfied with both food and service.', 4, '2024-08-21'),
(18, 18, 'Food was fine, but delivery was delayed.', 3, '2024-08-22'),
(19, 19, 'Excellent food and timely delivery. Highly recommended.', 5, '2024-08-23'),
(20, 20, 'Average food quality. Delivery was on time.', 3, '2024-08-24'),
(21, 21, 'Food was great, but delivery was delayed.', 4, '2024-08-25'),
(22, 22, 'Food was delivered on time and was delicious.', 5, '2024-08-26'),
(23, 23, 'Good food and timely delivery. Will order again.', 4, '2024-08-27'),
(24, 1, 'Delicious food and fast delivery. Very happy with the service.', 5, '2024-08-03'),
(25, 2, 'Food was good, but delivery took longer than expected.', 4, '2024-08-04'),
(26, 3, 'Order was acceptable but could have been better.', 3, '2024-08-07'),
(27, 4, 'Great food and timely delivery. Very satisfied.', 5, '2024-08-08'),
(28, 5, 'Perfect meal and prompt delivery. Very satisfied!', 5, '2024-08-09'),
(29, 6, 'Food was good, but packaging needs improvement.', 3, '2024-08-10'),
(30, 7, 'Satisfied with the food, but delivery was delayed.', 4, '2024-08-11');

CREATE TABLE MenuItems (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    restaurant_id INT,
    item_name VARCHAR(100) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    category VARCHAR(50) NOT NULL,
    FOREIGN KEY (restaurant_id) REFERENCES Restaurants(restaurant_id)
);

INSERT INTO MenuItems (restaurant_id, item_name, price, category)
VALUES 

(1, 'Paneer Butter Masala', 299.00, 'Main Course'),
(1, 'Garlic Naan', 90.00, 'Bread'),
(1, 'Dal Makhani', 250.00, 'Main Course'),
(1, 'Jeera Rice', 120.00, 'Main Course'),
(1, 'Gulab Jamun', 120.00, 'Dessert'),

(2, 'Chicken Tikka', 350.00, 'Appetizer'),
(2, 'Mutton Korma', 400.00, 'Main Course'),
(2, 'Naan', 80.00, 'Bread'),
(2, 'Raita', 90.00, 'Side'),
(2, 'Shahi Tukda', 150.00, 'Dessert'),

(3, 'Hyderabadi Biryani', 370.00, 'Main Course'),
(3, 'Mirchi Ka Salan', 250.00, 'Main Course'),
(3, 'Bagara Baingan', 220.00, 'Main Course'),
(3, 'Khubani Ka Meetha', 150.00, 'Dessert'),
(3, 'Dum Ka Kebab', 300.00, 'Appetizer'),

(4, 'Masala Dosa', 150.00, 'Main Course'),
(4, 'Sambar', 80.00, 'Side'),
(4, 'Idli', 70.00, 'Main Course'),
(4, 'Rasam', 60.00, 'Side'),
(4, 'Payasam', 120.00, 'Dessert'),

(5, 'Butter Chicken', 350.00, 'Main Course'),
(5, 'Paneer Tikka', 200.00, 'Appetizer'),
(5, 'Aloo Paratha', 200.00, 'Bread'),
(5, 'Rajma', 220.00, 'Main Course'),
(5, 'Ras Malai', 140.00, 'Dessert'),

(6, 'Chicken Biryani', 320.00, 'Main Course'),
(6, 'Mutton Biryani', 350.00, 'Main Course'),
(6, 'Hyderabadi Mirchi Ka Salan', 250.00, 'Main Course'),
(6, 'Raita', 90.00, 'Side'),
(6, 'Double Ka Meetha', 150.00, 'Dessert'),

(7, 'Fish Curry', 350.00, 'Main Course'),
(7, 'Prawn Masala', 400.00, 'Main Course'),
(7, 'Appam', 120.00, 'Bread'),
(7, 'Kerala Parotta', 100.00, 'Bread'),
(7, 'Payasam', 130.00, 'Dessert'),

(8, 'Chole Bhature', 250.00, 'Main Course'),
(8, 'Paneer Tikka', 200.00, 'Appetizer'),
(8, 'Aloo Tikki', 120.00, 'Appetizer'),
(8, 'Dhokla', 100.00, 'Appetizer'),
(8, 'Kheer', 120.00, 'Dessert'),

(9, 'Dhokla', 120.00, 'Appetizer'),
(9, 'Undhiyu', 300.00, 'Main Course'),
(9, 'Khandvi', 140.00, 'Appetizer'),
(9, 'Thepla', 150.00, 'Bread'),
(9, 'Shrikhand', 130.00, 'Dessert'),

(10, 'Andhra Chicken Curry', 350.00, 'Main Course'),
(10, 'Spicy Prawns', 400.00, 'Main Course'),
(10, 'Puliyodarai', 250.00, 'Main Course'),
(10, 'Gutti Vankaya', 220.00, 'Main Course'),
(10, 'Rawa Kesari', 130.00, 'Dessert'),

(11, 'Amritsari Kulcha', 150.00, 'Bread'),
(11, 'Butter Chicken', 350.00, 'Main Course'),
(11, 'Sarson Da Saag', 270.00, 'Main Course'),
(11, 'Makki Di Roti', 100.00, 'Bread'),
(11, 'Jalebi', 130.00, 'Dessert'),

(12, 'Macher Jhol', 350.00, 'Main Course'),
(12, 'Shorshe Ilish', 400.00, 'Main Course'),
(12, 'Chingri Malai Curry', 350.00, 'Main Course'),
(12, 'Rasgulla', 130.00, 'Dessert'),
(12, 'Sandesh', 120.00, 'Dessert'),

(13, 'Dosa', 130.00, 'Main Course'),
(13, 'Sambar', 80.00, 'Side'),
(13, 'Vada', 90.00, 'Appetizer'),
(13, 'Curd Rice', 120.00, 'Main Course'),
(13, 'Jaggery Pongal', 130.00, 'Dessert'),

(14, 'Vegetarian Thali', 500.00, 'Thali'),
(14, 'Non-Vegetarian Thali', 600.00, 'Thali'),
(14, 'Raita', 90.00, 'Side'),
(14, 'Pulao', 250.00, 'Main Course'),
(14, 'Gulab Jamun', 120.00, 'Dessert'),

(15, 'Dal Baati Churma', 350.00, 'Main Course'),
(15, 'Gatte Ki Sabzi', 300.00, 'Main Course'),
(15, 'Ker Sangri', 250.00, 'Main Course'),
(15, 'Lassi', 120.00, 'Beverage'),
(15, 'Rajasthan Churma', 130.00, 'Dessert'),

(16, 'Puttu and Kadala Curry', 300.00, 'Main Course'),
(16, 'Appam and Stew', 350.00, 'Main Course'),
(16, 'Meen Curry', 350.00, 'Main Course'),
(16, 'Onam Sadhya', 500.00, 'Thali'),
(16, 'Payasam', 120.00, 'Dessert'),

(17, 'Pani Puri', 100.00, 'Appetizer'),
(17, 'Bhel Puri', 120.00, 'Appetizer'),
(17, 'Aloo Chaat', 120.00, 'Appetizer'),
(17, 'Sev Puri', 100.00, 'Appetizer'),
(17, 'Dahi Puri', 130.00, 'Appetizer'),

(18, 'Puran Poli', 150.00, 'Dessert'),
(18, 'Misal Pav', 250.00, 'Main Course'),
(18, 'Vada Pav', 100.00, 'Appetizer'),
(18, 'Pithla Bhakri', 220.00, 'Main Course'),
(18, 'Modak', 140.00, 'Dessert'),

(19, 'Galouti Kebab', 400.00, 'Appetizer'),
(19, 'Awadhi Biryani', 350.00, 'Main Course'),
(19, 'Murg Musallam', 450.00, 'Main Course'),
(19, 'Roomali Roti', 100.00, 'Bread'),
(19, 'Shahi Tukda', 150.00, 'Dessert'),

(20, 'Bhel Puri', 120.00, 'Appetizer'),
(20, 'Pani Puri', 100.00, 'Appetizer'),
(20, 'Dahi Puri', 130.00, 'Appetizer'),
(20, 'Sev Puri', 100.00, 'Appetizer'),
(20, 'Aloo Tikki Chaat', 150.00, 'Appetizer');

CREATE TABLE OrderItems (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    item_id INT,
    quantity INT NOT NULL CHECK (quantity > 0),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (item_id) REFERENCES MenuItems(item_id)
);

INSERT INTO OrderItems (order_id, item_id, quantity) VALUES

(1, 1, 2),  
(1, 2, 3),  

(2, 3, 1),  
(2, 4, 2),  

(3, 5, 4),  
(3, 6, 2),  

(4, 7, 3),  
(4, 8, 2),  

(5, 9, 4),  
(5, 10, 2), 

(6, 11, 5), 
(6, 12, 3), 

(7, 13, 2), 
(7, 14, 3), 

(8, 15, 1), 
(8, 16, 4), 

(9, 17, 2), 
(9, 18, 1), 

(10, 19, 3), 
(10, 20, 2), 

(11, 21, 3), 
(11, 22, 4), 

(12, 23, 2), 
(12, 1, 4),  

(13, 3, 2),  
(13, 4, 2),  

(14, 5, 3),  
(14, 6, 4),  

(15, 7, 5),  
(15, 8, 3),  

(16, 9, 2),  
(16, 10, 3), 

(17, 11, 4), 
(17, 12, 2), 

(18, 13, 3), 
(18, 14, 2), 

(19, 15, 1), 
(19, 16, 2), 

(20, 17, 2), 
(20, 18, 1), 

(21, 19, 2), 
(21, 20, 1), 

(22, 21, 3), 
(22, 22, 4), 

(23, 23, 2), 
(23, 1, 3);  

CREATE TABLE Payment (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    payment_date DATETIME NOT NULL,
    amount_paid DECIMAL(10, 2) NOT NULL,
    payment_method VARCHAR(50) CHECK (payment_method IN ('Credit Card', 'Debit Card', 'UPI', 'Cash on Delivery')),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

INSERT INTO Payment (order_id, payment_date, amount_paid, payment_method) VALUES

(1, '2024-08-01', 750.00, 'Credit Card'),

(2, '2024-08-02', 600.00, 'Debit Card'),

(3, '2024-08-04', 0.00, 'Cash on Delivery'),

(4, '2024-08-01', 850.00, 'UPI'),

(5, '2024-08-03', 1200.00, 'Credit Card'),

(6, '2024-08-06', 500.00, 'Debit Card'),

(7, '2024-08-03', 950.00, 'Credit Card'),

(8, '2024-08-02', 650.00, 'UPI'),

(9, '2024-08-08', 0.00, 'Cash on Delivery'),

(10, '2024-08-01', 900.00, 'Credit Card'),

(11, '2024-08-06', 800.00, 'UPI'),

(12, '2024-08-10', 1100.00, 'Credit Card'),

(13, '2024-08-04', 950.00, 'Debit Card'),

(14, '2024-08-05', 1250.00, 'UPI'),

(15, '2024-08-06', 1300.00, 'Credit Card'),

(16, '2024-08-02', 850.00, 'Debit Card'),

(17, '2024-08-01', 800.00, 'Credit Card'),

(18, '2024-08-05', 1250.00, 'UPI'),

(19, '2024-08-03', 0.00, 'Cash on Delivery'),

(20, '2024-08-04', 700.00, 'Debit Card'),

(21, '2024-08-11', 0.00, 'Cash on Delivery'),

(22, '2024-08-11', 1250.00, 'Credit Card'),

(23, '2024-08-09', 700.00, 'UPI');

CREATE TABLE DeliveryPartners (
    partner_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    phone_number VARCHAR(15) UNIQUE NOT NULL,
    city VARCHAR(50) NOT NULL
);

INSERT INTO DeliveryPartners (name, phone_number, city) VALUES
('Partner 001', 'PARTNER-001', 'Mumbai'),
('Partner 002', 'PARTNER-002', 'Delhi'),
('Partner 003', 'PARTNER-003', 'Bengaluru'),
('Partner 004', 'PARTNER-004', 'Hyderabad'),
('Partner 005', 'PARTNER-005', 'Chennai'),
('Partner 006', 'PARTNER-006', 'Kolkata'),
('Partner 007', 'PARTNER-007', 'Pune'),
('Partner 008', 'PARTNER-008', 'Ahmedabad'),
('Partner 009', 'PARTNER-009', 'Jaipur'),
('Partner 010', 'PARTNER-010', 'Surat'),
('Partner 011', 'PARTNER-011', 'Kanpur'),
('Partner 012', 'PARTNER-012', 'Lucknow'),
('Partner 013', 'PARTNER-013', 'Nagpur'),
('Partner 014', 'PARTNER-014', 'Indore'),
('Partner 015', 'PARTNER-015', 'Coimbatore'),
('Partner 016', 'PARTNER-016', 'Vadodara'),
('Partner 017', 'PARTNER-017', 'Bhubaneswar'),
('Partner 018', 'PARTNER-018', 'Trivandrum'),
('Partner 019', 'PARTNER-019', 'Amritsar'),
('Partner 020', 'PARTNER-020', 'Dehradun'),
('Partner 021', 'PARTNER-021', 'Mysore'),
('Partner 022', 'PARTNER-022', 'Agra'),
('Partner 023', 'PARTNER-023', 'Gurgaon'),
('Partner 024', 'PARTNER-024', 'Chandigarh'),
('Partner 025', 'PARTNER-025', 'Raipur'),
('Partner 026', 'PARTNER-026', 'Ranchi'),
('Partner 027', 'PARTNER-027', 'Jodhpur'),
('Partner 028', 'PARTNER-028', 'Udaipur'),
('Partner 029', 'PARTNER-029', 'Faridabad'),
('Partner 030', 'PARTNER-030', 'Haridwar'),
('Partner 031', 'PARTNER-031', 'Gwalior'),
('Partner 032', 'PARTNER-032', 'Guntur'),
('Partner 033', 'PARTNER-033', 'Mangalore');

CREATE TABLE OrderDelivery (
    order_delivery_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    partner_id INT,
    delivery_time DATETIME NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (partner_id) REFERENCES DeliveryPartners(partner_id)
);

INSERT INTO OrderDelivery (order_id, partner_id, delivery_time) VALUES
(1, 4, '2024-08-21 10:30:00'),
(2, 5, '2024-08-21 11:00:00'),
(3, 2, '2024-08-21 11:30:00'),
(4, 4, '2024-08-21 12:00:00'),
(5, 6, '2024-08-21 12:30:00'),
(6, 6, '2024-08-21 13:00:00'),
(7, 3, '2024-08-21 13:30:00'),
(8, 6, '2024-08-21 14:00:00'),
(9, 5, '2024-08-21 14:30:00'),
(10, 9, '2024-08-21 15:00:00'),
(11, 1, '2024-08-21 15:30:00'),
(12, 7, '2024-08-21 16:00:00'),
(13, 3, '2024-08-21 16:30:00'),
(14, 4, '2024-08-21 17:00:00'),
(15, 2, '2024-08-21 17:30:00'),
(16, 5, '2024-08-21 18:00:00'),
(17, 12, '2024-08-21 18:30:00'),
(18, 8, '2024-08-21 19:00:00'),
(19, 13, '2024-08-21 19:30:00'),
(20, 12, '2024-08-21 20:00:00'),
(21, 14, '2024-08-22 10:30:00'),
(22, 18, '2024-08-22 11:00:00'),
(23, 2, '2024-08-22 11:30:00'),
(24, 4, '2024-08-22 12:00:00'),
(25, 10, '2024-08-22 12:30:00'),
(26, 16, '2024-08-22 13:00:00'),
(27, 13, '2024-08-22 13:30:00'),
(28, 16, '2024-08-22 14:00:00'),
(29, 5, '2024-08-22 14:30:00'),
(30, 9, '2024-08-22 15:00:00'),
(31, 1, '2024-08-22 15:30:00'),
(32, 7, '2024-08-22 16:00:00'),
(33, 3, '2024-08-22 16:30:00'),
(34, 4, '2024-08-22 17:00:00'),
(35, 2, '2024-08-22 17:30:00'),
(36, 7, '2024-08-22 18:00:00'),
(37, 6, '2024-08-22 18:30:00'),
(38, 8, '2024-08-22 19:00:00'),
(39, 4, '2024-08-22 19:30:00'),
(40, 2, '2024-08-22 20:00:00');

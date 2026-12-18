-- Swiggy-inspired food delivery analytics | Aashish Chauhan
-- MySQL 8.0 | Educational sample data
USE SwiggyPortfolioDB;

-- Q11. Orders in the latest 30 calendar days (original screenshot 325)
-- Anchor to the latest order date in this historical dataset; include the anchor and preceding 29 dates.
SELECT order_id, DATE(order_date) AS order_day, status, total_amount
FROM Orders
WHERE DATE(order_date) >= DATE_SUB(
    (SELECT MAX(DATE(order_date)) FROM Orders), INTERVAL 29 DAY
)
ORDER BY order_date, order_id;

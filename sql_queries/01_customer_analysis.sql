-- Swiggy-inspired food delivery analytics | Aashish Chauhan
-- MySQL 8.0 | Educational sample data
USE SwiggyPortfolioDB;

-- Q01. Customers located in Delhi (original screenshot 110)
-- List customers in Delhi; use IDs and anonymized names.
SELECT customer_id, name AS customer_name, city
FROM Customers
WHERE city = 'Delhi'
ORDER BY customer_id;

-- Q03. Order frequency by customer (original screenshot 114)
-- Include customers with zero orders using LEFT JOIN; count order IDs rather than rows.
SELECT c.customer_id, c.name AS customer_name,
       COUNT(o.order_id) AS total_orders
FROM Customers AS c
LEFT JOIN Orders AS o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.name
ORDER BY total_orders DESC, c.customer_id;

-- Q04. Customers with at least one order (original screenshot 116)
-- Return one row per customer, not one per order.
SELECT DISTINCT c.customer_id, c.name AS customer_name
FROM Customers AS c
JOIN Orders AS o ON o.customer_id = c.customer_id
ORDER BY c.customer_id;

-- Q07. Customers who never ordered (original screenshot 143)
-- Identify registered customers without any order using an anti-join.
SELECT c.customer_id, c.name AS customer_name
FROM Customers AS c
LEFT JOIN Orders AS o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL
ORDER BY c.customer_id;

-- Q08. Mumbai customer order frequency (original screenshot 144)
-- Include all Mumbai customers, including those with zero orders.
SELECT c.customer_id, c.name AS customer_name, c.city,
       COUNT(o.order_id) AS total_orders
FROM Customers AS c
LEFT JOIN Orders AS o ON o.customer_id = c.customer_id
WHERE c.city = 'Mumbai'
GROUP BY c.customer_id, c.name, c.city
ORDER BY total_orders DESC, c.customer_id;

-- Q10. Customers ordering on exactly three different days (original screenshot 158)
-- Count distinct calendar dates, not transactions.
SELECT c.customer_id, c.name AS customer_name,
       COUNT(DISTINCT DATE(o.order_date)) AS distinct_order_days
FROM Orders AS o
JOIN Customers AS c ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
HAVING COUNT(DISTINCT DATE(o.order_date)) = 3
ORDER BY c.customer_id;

-- Q13. Customers in the same city ordering from the same restaurant on different dates (original screenshot 335)
-- Preserve the CTE/self-join approach; remove mirrored pairs and duplicate customer/restaurant/day records. Each row is a pair of customer-days.
WITH customer_visits AS (
    SELECT DISTINCT c.customer_id, c.name AS customer_name, c.city,
           DATE(o.order_date) AS order_day, r.restaurant_id
    FROM Customers AS c
    JOIN Orders AS o ON o.customer_id = c.customer_id
    JOIN Restaurants AS r ON r.restaurant_id = o.restaurant_id
)
SELECT a.city, a.restaurant_id,
       a.customer_id AS customer_id_1, a.customer_name AS customer_1,
       a.order_day AS order_day_1,
       b.customer_id AS customer_id_2, b.customer_name AS customer_2,
       b.order_day AS order_day_2
FROM customer_visits AS a
JOIN customer_visits AS b ON a.city = b.city
    AND a.restaurant_id = b.restaurant_id
    AND a.customer_id < b.customer_id
    AND a.order_day <> b.order_day
ORDER BY a.city, a.restaurant_id, a.customer_id, b.customer_id,
         a.order_day, b.order_day;

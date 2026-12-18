-- Swiggy-inspired food delivery analytics | Aashish Chauhan
-- MySQL 8.0 | Educational sample data
USE SwiggyPortfolioDB;

-- Q02. Average restaurant rating in Mumbai (original screenshot 112)
-- Compute the city-level mean of nonmissing restaurant ratings; report coverage.
SELECT city, ROUND(AVG(rating), 2) AS avg_rating,
       COUNT(rating) AS rated_restaurants,
       COUNT(*) AS total_restaurants
FROM Restaurants
WHERE city = 'Mumbai'
GROUP BY city;

-- Q05. Completed order value by restaurant (original screenshot 140)
-- Use completed orders only; this is restaurant order value, not net platform revenue. Include restaurants with zero completed orders.
SELECT r.restaurant_id, r.name AS restaurant_name,
       COUNT(o.order_id) AS completed_orders,
       ROUND(COALESCE(SUM(o.total_amount), 0), 2) AS completed_order_value
FROM Restaurants AS r
LEFT JOIN Orders AS o ON o.restaurant_id = r.restaurant_id
    AND o.status = 'Completed'
GROUP BY r.restaurant_id, r.name
ORDER BY completed_order_value DESC, r.restaurant_id;

-- Q06. Top five rated restaurants (original screenshot 141)
-- Each restaurant has one stored rating; exclude NULL and use ID to break ties.
SELECT restaurant_id, name AS restaurant_name, city, rating
FROM Restaurants
WHERE rating IS NOT NULL
ORDER BY rating DESC, restaurant_id
LIMIT 5;

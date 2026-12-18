-- Swiggy-inspired food delivery analytics | Aashish Chauhan
-- MySQL 8.0 | Educational sample data
USE SwiggyPortfolioDB;

-- Q09. Delivery partners with more than one confirmed delivered order (original screenshot 146)
-- Use latest delivery update and Completed order status. This is an order-level confirmation proxy, not proof of individual partner completion.
WITH latest_updates AS (
    SELECT order_id, status,
           ROW_NUMBER() OVER (
               PARTITION BY order_id ORDER BY update_time DESC, delivery_id DESC
           ) AS update_rank
    FROM DeliveryUpdates
)
SELECT dp.partner_id, dp.name AS partner_name,
       COUNT(DISTINCT od.order_id) AS confirmed_delivered_orders
FROM DeliveryPartners AS dp
JOIN OrderDelivery AS od ON od.partner_id = dp.partner_id
JOIN Orders AS o ON o.order_id = od.order_id
JOIN latest_updates AS lu ON lu.order_id = o.order_id
    AND lu.update_rank = 1
WHERE o.status = 'Completed' AND lu.status = 'Delivered'
GROUP BY dp.partner_id, dp.name
HAVING COUNT(DISTINCT od.order_id) > 1
ORDER BY confirmed_delivered_orders DESC, dp.partner_id;

-- Q12. Delivery partner with the widest customer reach (original screenshot 330)
-- Count distinct customers associated with assigned orders; return every partner tied for the maximum. Assignments need not represent successful deliveries.
WITH partner_reach AS (
    SELECT dp.partner_id, dp.name AS partner_name,
           COUNT(DISTINCT c.customer_id) AS unique_customers
    FROM DeliveryPartners AS dp
    JOIN OrderDelivery AS od ON od.partner_id = dp.partner_id
    JOIN Orders AS o ON o.order_id = od.order_id
    JOIN Customers AS c ON c.customer_id = o.customer_id
    GROUP BY dp.partner_id, dp.name
)
SELECT partner_id, partner_name, unique_customers
FROM partner_reach
WHERE unique_customers = (SELECT MAX(unique_customers) FROM partner_reach)
ORDER BY partner_id;

# Validation and reconstructed query index

All 13 queries were reconstructed from the numbered screenshots. They were executed against the anonymized seed data using SQLite with minimal syntax adaptations (auto-increment DDL, database selection and the Q11 date subtraction). Foreign-key checks passed. **Native MySQL 8.0 execution has not been performed; rerun the scripts in Workbench before publishing.**

## Dataset counts

| Table | Rows |
|---|---:|
| Complaints | 16 |
| Customers | 30 |
| DeliveryPartners | 33 |
| DeliveryUpdates | 50 |
| Feedback | 30 |
| MenuItems | 100 |
| OrderDelivery | 40 |
| OrderItems | 46 |
| Orders | 54 |
| Payment | 23 |
| Restaurants | 30 |

## Query execution results

Samples below are actual compatibility-check outputs, capped at five rows each. They are not MySQL Workbench screenshots. Full results can be reproduced by executing the supplied SQL files.

### Q01 — Customers located in Delhi
Source: Screenshot (110).webp. Returned 3 row(s).

| customer_id | customer_name | city |
| --- | --- | --- |
| 2 | Customer 002 | Delhi |
| 5 | Customer 005 | Delhi |
| 18 | Customer 018 | Delhi |

### Q02 — Average restaurant rating in Mumbai
Source: Screenshot (112).webp. Returned 1 row(s).

| city | avg_rating | rated_restaurants | total_restaurants |
| --- | --- | --- | --- |
| Mumbai | 4.30 | 3 | 4 |

### Q03 — Order frequency by customer
Source: Screenshot (114).webp. Returned 30 row(s).

| customer_id | customer_name | total_orders |
| --- | --- | --- |
| 5 | Customer 005 | 4 |
| 2 | Customer 002 | 3 |
| 3 | Customer 003 | 3 |
| 6 | Customer 006 | 3 |
| 7 | Customer 007 | 3 |

### Q04 — Customers with at least one order
Source: Screenshot (116).webp. Returned 23 row(s).

| customer_id | customer_name |
| --- | --- |
| 1 | Customer 001 |
| 2 | Customer 002 |
| 3 | Customer 003 |
| 4 | Customer 004 |
| 5 | Customer 005 |

### Q05 — Completed order value by restaurant
Source: Screenshot (140).webp. Returned 30 row(s).

| restaurant_id | restaurant_name | completed_orders | completed_order_value |
| --- | --- | --- | --- |
| 3 | Biryani House | 5 | 5300.00 |
| 19 | Awadhi Zaika | 4 | 4150.00 |
| 10 | Andhra Spice | 4 | 4050.00 |
| 13 | South Treat | 4 | 2950.00 |
| 9 | Gujarat Express | 3 | 2550.00 |

### Q06 — Top five rated restaurants
Source: Screenshot (141).webp. Returned 5 row(s).

| restaurant_id | restaurant_name | city | rating |
| --- | --- | --- | --- |
| 3 | Biryani House | Hyderabad | 4.80 |
| 22 | Paradise Biryani | Hyderabad | 4.80 |
| 6 | Royal Biryani | Kolkata | 4.70 |
| 30 | Lucknowi Nawabi | Lucknow | 4.70 |
| 12 | Flavours of Bengal | Kolkata | 4.60 |

### Q07 — Customers who never ordered
Source: Screenshot (143).webp. Returned 7 row(s).

| customer_id | customer_name |
| --- | --- |
| 24 | Customer 024 |
| 25 | Customer 025 |
| 26 | Customer 026 |
| 27 | Customer 027 |
| 28 | Customer 028 |

### Q08 — Mumbai customer order frequency
Source: Screenshot (144).webp. Returned 4 row(s).

| customer_id | customer_name | city | total_orders |
| --- | --- | --- | --- |
| 3 | Customer 003 | Mumbai | 3 |
| 1 | Customer 001 | Mumbai | 2 |
| 19 | Customer 019 | Mumbai | 2 |
| 23 | Customer 023 | Mumbai | 2 |

### Q09 — Delivery partners with more than one confirmed delivered order
Source: Screenshot (146).webp. Returned 3 row(s).

| partner_id | partner_name | confirmed_delivered_orders |
| --- | --- | --- |
| 4 | Partner 004 | 3 |
| 2 | Partner 002 | 2 |
| 5 | Partner 005 | 2 |

### Q10 — Customers ordering on exactly three different days
Source: Screenshot (158).webp. Returned 6 row(s).

| customer_id | customer_name | distinct_order_days |
| --- | --- | --- |
| 2 | Customer 002 | 3 |
| 6 | Customer 006 | 3 |
| 8 | Customer 008 | 3 |
| 14 | Customer 014 | 3 |
| 15 | Customer 015 | 3 |

### Q11 — Orders in the latest 30 calendar days
Source: Screenshot (325).webp. Returned 54 row(s).

| order_id | order_day | status | total_amount |
| --- | --- | --- | --- |
| 1 | 2024-08-01 | Completed | 750 |
| 4 | 2024-08-01 | Completed | 850 |
| 11 | 2024-08-01 | Completed | 900 |
| 16 | 2024-08-01 | Completed | 950 |
| 22 | 2024-08-01 | Completed | 450 |

### Q12 — Delivery partner with the widest customer reach
Source: Screenshot (330).webp. Returned 1 row(s).

| partner_id | partner_name | unique_customers |
| --- | --- | --- |
| 4 | Partner 004 | 6 |

### Q13 — Customers in the same city ordering from the same restaurant on different dates
Source: Screenshot (335).webp. Returned 3 row(s).

| city | restaurant_id | customer_id_1 | customer_1 | order_day_1 | customer_id_2 | customer_2 | order_day_2 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Delhi | 3 | 5 | Customer 005 | 2024-08-04 | 18 | Customer 018 | 2024-08-05 |
| Delhi | 3 | 5 | Customer 005 | 2024-08-07 | 18 | Customer 018 | 2024-08-05 |
| Mumbai | 8 | 19 | Customer 019 | 2024-08-03 | 23 | Customer 023 | 2024-08-09 |

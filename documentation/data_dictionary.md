# Database documentation

## Source and privacy

The public database is a sanitized copy of the supplied educational Swiggy-inspired SQL script. Customer names, personal email addresses, phone numbers and residential addresses, plus delivery partners' names and phone numbers, were replaced with non-contactable dummy labels. Missing values, IDs, foreign keys and transactional values are unchanged. The schema has been renamed to `SwiggyPortfolioDB` to avoid conflict with the original. Misleading seed comments were removed. No major transactional repairs or new business records were introduced.

## Table grain and keys

All IDs in the PK column are auto-incremented integers; foreign keys in this source schema are nullable unless specified otherwise. Each row represents the stated grain, not necessarily a unique combination of its foreign keys.

| Table | Grain / purpose | Primary key | Foreign keys | Other fields |
|---|---|---|---|---|
| Customers | Registered customer | customer_id | — | name, email, phone_number, city, address |
| Restaurants | Restaurant listing | restaurant_id | — | name, city, cuisine, rating |
| Orders | Order transaction | order_id | customer_id → Customers; restaurant_id → Restaurants | order_date, total_amount, status |
| MenuItems | Restaurant menu listing | item_id | restaurant_id → Restaurants | item_name, price, category |
| OrderItems | Order line | order_item_id | order_id → Orders; item_id → MenuItems | quantity |
| Payment | Payment record | payment_id | order_id → Orders | payment_date, amount_paid, payment_method |
| DeliveryPartners | Registered delivery partner | partner_id | — | name, phone_number, city |
| OrderDelivery | Delivery assignment record | order_delivery_id | order_id → Orders; partner_id → DeliveryPartners | delivery_time |
| DeliveryUpdates | Order-level delivery update | delivery_id | order_id → Orders | status, update_time |
| Feedback | Customer feedback record | feedback_id | order_id → Orders; customer_id → Customers | rating, comments, feedback_date |
| Complaints | Complaint record | complaint_id | order_id → Orders; customer_id → Customers | complaint_text, complaint_date, status |

The SQL creation script is authoritative for exact data types, constraints and valid status values. The diagram shows parent-to-child relationships; each permits zero or more child records, while a nullable FK permits a missing parent association.

## KPI definitions and decisions

| Metric | Definition |
|---|---|
| Customer order count | Count of order IDs per customer, all statuses; includes customers with zero orders |
| Active / inactive customer | Has at least one order / has no orders (not a time-based retention metric) |
| Distinct order days | Count of distinct calendar dates for all orders |
| Average restaurant rating | Mean of available stored ratings, ignoring NULL |
| Completed order value | Sum of Orders.total_amount where status is Completed; not platform net revenue |
| Recent orders | Latest observed order calendar date and preceding 29 days, inclusive |
| Confirmed delivered order proxy | Distinct assigned order with Completed order status and latest delivery update marked Delivered; not partner-verified completion |
| Partner customer reach | Distinct customers associated with that partner's assigned orders, regardless of status |
| Shared restaurant preference | Pair of distinct customers in the same city ordering from the same restaurant on different calendar dates; deduplicated at customer/restaurant/day grain |

## Data quality notes

Referential integrity does not guarantee business consistency. For example, a delivery update may contradict an order status, an item may belong to a different restaurant, or complaint and feedback customer IDs may not match the associated order customer. Payment and item coverage is incomplete. Preserve these as source limitations rather than assuming the contradictory values represent real operations. The dataset is unsuitable for reliable delivery duration metrics or payment reconciliation without additional correction and verification.

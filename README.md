<h1 align="center">Food Delivery Business Analytics</h1>

<p align="center"><strong>Swiggy-inspired SQL case study</strong></p>

<p align="center">
  <img src="https://img.shields.io/badge/MySQL-8.0-00758F?style=flat-square&amp;logo=mysql&amp;logoColor=white" alt="MySQL 8.0">
  <img src="https://img.shields.io/badge/SQL-Business%20Analytics-F97316?style=flat-square" alt="SQL business analytics">
  <img src="https://img.shields.io/badge/Analysis-13%20Queries-238636?style=flat-square" alt="13 queries">
  <img src="https://img.shields.io/badge/Dataset-Educational-64748B?style=flat-square" alt="Educational dataset">
</p>

<p align="center">
  <a href="#key-insights">Key insights</a> ·
  <a href="#sql-analysis">SQL analysis</a> ·
  <a href="#query-results">Query results</a> ·
  <a href="#database-schema">Database schema</a> ·
  <a href="#getting-started">Getting started</a>
</p>

---

## Project overview

This project uses MySQL to explore customer purchasing behaviour, restaurant performance, order activity and delivery partner operations. The goal is to convert transactional data into actionable business insights.

| 11 tables | 54 orders | 30 customers | 30 restaurants |
| :---: | :---: | :---: | :---: |
| Relational database | Order records | Registered users | Restaurant listings |

**Tools:** MySQL 8.0 · MySQL Workbench  
**Analysis period:** 1–15 August 2024  
**Dataset:** Educational sample data inspired by Swiggy, not official company data.

## Key insights

| Metric | Result | Business implication |
| --- | ---: | --- |
| Customer activation (ever ordered) | **76.7%** | 7 of 30 customers never placed an order. Explore first-order activation. |
| Highest completed order value | **5,300.00** | Biryani House leads with 5 completed orders. |
| Average Mumbai restaurant rating | **4.30 / 5** | Based on 3 rated restaurants out of 4. Improve rating coverage. |
| Customers ordering on 3 distinct days | **6** | Explore recurring purchase patterns over a longer period. |
| Widest delivery partner customer reach | **6 customers** | Partner 004 leads by assigned customer reach. |

## SQL analysis

The project consists of **13 business questions across 4 analytical domains**.

| Domain | Business questions | SQL scripts |
| --- | --- | --- |
| Customer analytics | Customer distribution, frequency, active and inactive customers, shared preferences | [7 queries →](sql_queries/01_customer_analysis.sql) |
| Restaurant analytics | Average ratings, completed order value, top-rated restaurants | [3 queries →](sql_queries/02_restaurant_analysis.sql) |
| Order analytics | Orders in the latest 30 calendar days of the data | [1 query →](sql_queries/03_order_analysis.sql) |
| Delivery analytics | Confirmed delivered-order proxy, unique customer reach | [2 queries →](sql_queries/04_delivery_partner_analysis.sql) |

**SQL concepts:** Joins · Aggregations · GROUP BY & HAVING · CTEs · Subqueries · Window functions · Self-joins · Date functions · NULL handling

## Query results

Actual MySQL Workbench results from six representative queries. Open any analysis below to inspect the SQL and result grid.

### Featured analysis — Restaurant performance

![Restaurant completed order value](screenshots/restaurant_revenue.png)

*Q05 — Completed order value by restaurant (visible rows).*

<details>
<summary><strong>Q03 · Customer order frequency</strong></summary>

![Customer order frequency](screenshots/customer_order_frequency.png)

</details>

<details>
<summary><strong>Q06 · Top five rated restaurants</strong></summary>

![Top five rated restaurants](screenshots/top_rated_restaurants.png)

</details>

<details>
<summary><strong>Q09 · Delivery partner performance</strong></summary>

![Delivery partner performance](screenshots/delivery_partner_performance.png)

</details>

<details>
<summary><strong>Q12 · Delivery partner customer reach</strong></summary>

![Delivery partner customer reach](screenshots/partner_customer_reach.png)

</details>

<details>
<summary><strong>Q13 · Shared restaurant preferences</strong></summary>

![Shared restaurant preferences](screenshots/customer_preferences.png)

</details>

## Database schema

The database connects 11 tables covering customers, restaurants, orders, menu items, payments, deliveries, feedback and complaints. Customer and delivery partner identity and contact details are anonymized.

![Relational database schema](documentation/database_schema.png)

[Data dictionary & KPI definitions](documentation/data_dictionary.md) · [Validation & sample outputs](documentation/validation.md)

## Getting started

1. Download or clone this repository.
2. Open MySQL Workbench and connect to MySQL Server 8.0.16 or later.
3. Execute [swiggy_database.sql](database/swiggy_database.sql) once in a fresh `SwiggyPortfolioDB` schema. Existing data is not dropped.
4. Open the four files in `sql_queries/` and execute the analyses.

```text
database/        Anonymized SQL database
sql_queries/     Four business analysis scripts
documentation/   Database schema, dictionary and validation
screenshots/     Verified MySQL query previews
README.md        Project overview
```

## Validation & limitations

- All 13 queries passed SQLite compatibility testing; six representative queries were also verified against MySQL Workbench screenshots. The remaining seven have not been independently verified in MySQL here.
- This is a small historical sample with missing values and inconsistent transactional records. Findings cannot be generalized to Swiggy.
- Completed order value is not platform profit or net revenue. The source does not specify a currency.
- Delivery completion uses order status and the latest delivery update as an order-level proxy; partner reach includes assigned orders regardless of status.

---

<p align="center"><strong>Aashish Chauhan</strong><br>Data Analytics Portfolio</p>

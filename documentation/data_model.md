# Data Model Documentation

## 1. Overview

This document describes the relational data model implemented in the ETL Sales Analytics Project using Neon PostgreSQL.

The database consists of source tables, transaction tables, a consolidated sales fact table, and analytical summary tables.

## 2. Database Tables

### 2.1 Source and Master Tables

| Table | Description | Records |
|---|---|---:|
| customers | Customer information | 10,000 |
| products | Product information | 6,072 |
| product_categories | Product category information | 6 |
| suppliers | Supplier information | 157 |
| coupons | Coupon information | 10 |

### 2.2 Transaction and Activity Tables

| Table | Description | Records |
|---|---|---:|
| orders | Customer order transactions | 100,000 |
| order_items | Detailed products within orders | 1,000,000 |
| login_attempts | Customer login activity | 1,000,000 |

### 2.3 Fact and Analytical Tables

| Table | Description |
|---|---|
| fact_sales | Consolidated sales transaction data |
| product_sales_trend | Aggregated product sales over time |
| regional_sales_performance | Aggregated sales performance by country |
| sales_by_product_category | Aggregated sales by product category |
| supplier_performance | Aggregated supplier performance |

## 3. Primary Key Candidates

The following columns were validated as candidate primary keys based on uniqueness and non-null checks.

| Table | Candidate Primary Key |
|---|---|
| customers | id |
| orders | id |
| order_items | id |
| products | id |
| product_categories | id |
| suppliers | id |
| coupons | id |
| login_attempts | id |

All eight candidate columns contain unique, non-null values.

Note: These are logically validated primary key candidates. Primary key constraints have not yet been physically implemented in PostgreSQL.

## 4. Foreign Key Relationships

The following relationships were validated using LEFT JOIN checks.

| Child Table | Foreign Key Candidate | Parent Table | Referenced Column |
|---|---|---|---|
| orders | customer_id | customers | id |
| order_items | order_id | orders | id |
| order_items | product_id | products | id |
| products | category_id | product_categories | id |
| products | supplier_id | suppliers | id |
| login_attempts | customer_id | customers | id |

The first five relationships achieved complete referential matching.

## 5. Referential Integrity Validation

The login_attempts table contains 45 customer references that do not match any record in the customers table.

| Metric | Result |
|---|---:|
| Total login attempts | 1,000,000 |
| Matched customer references | 999,955 |
| Unmatched customer references | 45 |
| Referential matching rate | 99.9955% |

These unmatched records are documented as data quality issues and require appropriate handling during analysis.

## 6. Logical Relationship Overview

The main business relationships are:

- One customer can have multiple orders.
- One order can contain multiple order items.
- One product can appear in multiple order items.
- One product category can contain multiple products.
- One supplier can provide multiple products.
- One customer can have multiple login attempts.

## 7. Database Constraints

Although candidate primary keys and foreign key relationships have been validated through data profiling, the database currently has no explicitly defined PRIMARY KEY or FOREIGN KEY constraints.

The relationships documented here represent logically validated relationships rather than physically enforced database constraints.

## 8. Database Technology

- Database: Neon PostgreSQL
- Query Language: SQL
- Data Processing: Python
- Development Environment: Google Colab
- Version Control: Git and GitHub

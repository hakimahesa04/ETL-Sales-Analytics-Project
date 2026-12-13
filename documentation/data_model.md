# Data Model Documentation

## 1. Overview

This document describes the relational data model used in the ETL Sales Analytics Project.

The data model organizes the processed datasets into relational tables in Neon PostgreSQL to support data integration, validation, and analytical queries.

## 2. Main Tables

The project includes the following source datasets:

| Table / Dataset | Description |
|---|---|
| customers | Customer information |
| login_attempts | Customer login activity |
| orders | Customer transaction records |
| order_items | Detailed products within each order |
| products | Product information |
| product_category | Product category information |
| suppliers | Supplier information |
| coupons | Coupon information |

## 3. Relationship Overview

The expected business relationships between the datasets include:

- Customers and Orders: A customer may have multiple orders.
- Orders and Order Items: An order may contain multiple order items.
- Products and Order Items: A product may appear in multiple order items.
- Product Categories and Products: A category may contain multiple products.
- Suppliers and Products: A supplier may provide multiple products.
- Customers and Login Attempts: A customer may have multiple login attempts.

These relationships describe the expected business structure. Actual database constraints and foreign keys must be verified against the implemented PostgreSQL schema.

## 4. Primary Keys and Foreign Keys

Primary keys uniquely identify records within a table.

Foreign keys connect records between related tables and help maintain referential integrity.

The exact primary key and foreign key columns will be documented based on the implemented database schema.

## 5. Referential Integrity

Referential integrity is checked to ensure that foreign key values refer to valid records in the corresponding parent tables.

During data validation, unmatched customer references in the login attempts dataset were identified and require further handling.

## 6. Database Technology

- Database: Neon PostgreSQL
- Query Language: SQL
- Data Processing: Python
- Development Environment: Google Colab

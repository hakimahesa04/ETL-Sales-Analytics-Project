# Data Dictionary

## 1. Overview

This document describes the datasets used in the ETL Sales Analytics Project, including their sources, formats, and purposes.

## 2. Source Datasets

| Dataset | File Format | Number of Records | Description |
|---|---|---:|---|
| Coupons | JSON | 10 | Coupon information |
| Customers | CSV | 10,000 | Customer information |
| Login Attempts | JSON | 1,000,000 | Customer login activity |
| Orders | Parquet | 100,000 | Customer order transactions |
| Order Items | Avro | 1,000,000 | Detailed products within orders |
| Product Category | XLS | 6 | Product category information |
| Products | XLS | 6,072 | Product information |
| Suppliers | XLS | 157 | Supplier information |

## 3. Dataset Descriptions

### Customers
Contains customer-related information used to identify and analyze customer records.

### Login Attempts
Contains customer login activity records.

### Orders
Contains transaction-level information about customer orders.

### Order Items
Contains detailed information about products included in each order.

### Products
Contains product attributes and information.

### Product Category
Contains product category classifications.

### Suppliers
Contains supplier-related information.

### Coupons
Contains coupon information used in the dataset.

## 4. Database Structure

The datasets are loaded into Neon PostgreSQL and organized into relational tables for further analysis.

Detailed column names, data types, constraints, and relationships will be documented based on the final database schema.

## 5. Notes

- Source datasets consist of multiple file formats.
- The data is processed using Python before being loaded into PostgreSQL.
- PostgreSQL is used for data storage, validation, and analytical queries.
- Tableau is used for data visualization.

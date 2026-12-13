# Dataset Documentation

## Overview

This folder contains the raw datasets used in the ETL and Sales Analytics project.

The datasets are provided in multiple file formats, including CSV, JSON, Excel, Parquet, and Avro. These files serve as the source data for the extraction, transformation, and loading process.

## Dataset Inventory

| Dataset | File Format | Number of Records | Description |
|---|---|---:|---|
| Coupons | JSON | 10 | Coupon and discount information |
| Customers | CSV | 10,000 | Customer information |
| Login Attempts | JSON | 1,000,000 | Customer login activity |
| Orders | Parquet | 100,000 | Customer order transactions |
| Order Items | Avro | 1,000,000 | Product details within each order |
| Product Categories | Excel | 6 | Product category information |
| Products | Excel | 6,072 | Product information, price, and supplier references |
| Suppliers | Excel | 157 | Supplier information and country coordinates |

## Source Data Structure

The datasets contain information about:

- Customers
- Orders and order items
- Products and product categories
- Coupons and discounts
- Suppliers
- Customer login activities

## Data Usage

The datasets are used for:

1. Data extraction using Python.
2. Initial data cleaning and transformation.
3. Loading data into Neon PostgreSQL.
4. Data modeling and SQL-based analysis.
5. Sales performance visualization using Tableau Cloud.

## Notes

- The original source files are maintained in their respective formats.
- Missing values in `order_items.coupon_id` represent order items without an applied coupon and are preserved as NULL values.
- The raw datasets are kept separate from the transformed datasets.

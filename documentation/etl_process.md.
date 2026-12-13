# ETL Process Documentation

## 1. Project Overview

This project implements an ETL (Extract, Transform, Load) pipeline to process sales data from multiple file formats and prepare it for analytical purposes.

The project uses:
- **Python (Google Colab):** Data extraction and transformation.
- **Neon PostgreSQL:** Data warehouse storage.
- **SQL:** Data validation and analysis.
- **Tableau:** Data visualization and dashboard development.

## 2. Extract

The extraction process collects data from multiple source files with different formats, including:

- CSV
- JSON
- Parquet
- Avro
- Excel (.xls)

Python is used to read and combine the source datasets.

## 3. Transform

The transformation process prepares the extracted data for analysis through:

- Data type validation.
- Handling missing and inconsistent values.
- Checking duplicate records.
- Validating relationships between tables.
- Preparing structured datasets for PostgreSQL.

## 4. Load

The transformed datasets are loaded into Neon PostgreSQL.

The database serves as the central storage for structured data used in subsequent SQL analysis and visualization.

## 5. Data Validation

Data validation is performed using SQL to check:

- Total records in each table.
- Missing values.
- Duplicate records.
- Referential integrity between related tables.

## 6. Data Analysis and Visualization

The processed data is queried using SQL and connected to Tableau to develop an interactive sales dashboard.

The dashboard includes:
- Total Sales
- Total Units Sold
- Total Orders
- Total Products
- Sales Trend
- Sales by Category
- Top 10 Products
- Sales by Supplier Country

## 7. Technology Stack

| Component | Technology |
|---|---|
| Programming Language | Python |
| Development Environment | Google Colab |
| Database | Neon PostgreSQL |
| Query Language | SQL |
| Visualization | Tableau |
| Version Control | Git & GitHub |

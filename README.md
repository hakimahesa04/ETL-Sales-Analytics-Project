# ETL Sales Analytics Project

## Project Overview

This project focuses on building an end-to-end data pipeline and sales analytics solution using multiple data sources and formats.

The project covers data extraction, transformation, loading (ETL), data validation, relational data exploration, SQL-based analysis, and dashboard development.

The processed data is stored in a PostgreSQL database hosted on Neon and used to develop an interactive sales analytics dashboard in Tableau.

## Project Objectives

- Build an ETL pipeline from multiple data sources and file formats.
- Perform data cleaning, transformation, and validation.
- Store structured data in a PostgreSQL database.
- Explore relationships between datasets.
- Analyze sales performance using SQL.
- Develop a sales analytics dashboard using Tableau.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data extraction and transformation |
| Google Colab | ETL development environment |
| PostgreSQL | Database and data warehouse |
| Neon | Cloud PostgreSQL hosting |
| SQL | Data validation, modeling, and analysis |
| Tableau | Data visualization and dashboard |
| GitHub | Version control and project documentation |

## Data Sources

The project uses multiple datasets in different file formats, including:

- CSV
- JSON
- Parquet
- Avro
- Excel

The datasets cover customers, orders, order items, products, product categories, suppliers, coupons, and login activities.

## ETL Process

1. **Extract:** Retrieve data from multiple source files.
2. **Transform:** Process and prepare datasets for analysis.
3. **Load:** Store processed datasets in PostgreSQL on Neon.
4. **Validate:** Check record counts, candidate keys, and relationships between tables.
5. **Analyze:** Use SQL queries to generate sales performance insights.
6. **Visualize:** Present analytical results through Tableau.

## Data Quality Validation

Several data quality checks were performed, including:

- Record count validation.
- Candidate primary key uniqueness checks.
- Foreign key relationship checks.
- Referential integrity validation.

One data quality issue was identified in the `login_attempts` table: 45 records contain `customer_id` values that do not match the `customers` table. These records were documented for further investigation.

## Dashboard

The dashboard presents sales performance for the period of February 1–20, 2023.

Main dashboard components:

- Total Sales
- Total Units Sold
- Total Orders
- Total Products
- Sales Trend
- Sales by Product Category
- Top 10 Products by Sales
- Sales by Supplier Country

**[View Sales Analytics Dashboard (PDF)](dashboard/Dashboard.pdf)**

## Repository Structure

```text
ETL-Sales-Analytics-Project/
│
├── data/
│   └── raw/
│
├── notebooks/
│   └── ETL notebook
│
├── sql/
│   ├── 01_data_validation.sql
│   ├── 02_data_modeling.sql
│   └── 03_data_analysis.sql
│
├── dashboard/
│   └── dashboard.pdf
│
├── documentation/
│   ├── etl_process.md
│   ├── data_dictionary.md
│   └── data_model.md
│
├── README.md
└── requirements.txt
```

## Project Status

The ETL pipeline, database validation, SQL analysis scripts, project documentation, and Tableau dashboard have been developed and documented.

Further improvements may include implementing database constraints, handling unmatched customer references, and expanding the analytical dashboard.

---

**Author:** Hakim Jufa Mahesa  
**Project:** ETL Sales Analytics

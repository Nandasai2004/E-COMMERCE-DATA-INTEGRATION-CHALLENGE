# ShopSphere – E-Commerce Data Integration Challenge

## Project Overview

ShopSphere is an end-to-end E-Commerce Data Integration project developed as part of the HCLTech Day 03 Hackathon.

The main objective is to integrate data from multiple e-commerce sources, including website and mobile orders, customers, products, payments, and deliveries, into a centralized database.

Python is used for data ingestion, cleaning, transformation, and integration. MySQL is used for centralized data storage and SQL analysis. **Tableau Public is used to create interactive dashboards and visualize business insights.**

## Project Architecture

![ShopSphere Project Architecture](architecture.png)

## Technologies Used

| Technology | Purpose |
|---|---|
| Python | Data processing and integration |
| Jupyter Notebook | Data analysis and ETL implementation |
| Pandas | Data cleaning and transformation |
| MySQL | Centralized database management |
| SQL | Business analysis and reconciliation |
| Tableau Public | Data visualization and interactive dashboards |
| Git & GitHub | Version control and project management |

## Dataset Description

The project uses the following source datasets:

- `website_orders.csv` – Website order transactions
- `mobile_orders.csv` – Mobile application orders
- `customers.csv` – Customer information
- `products.csv` – Product details
- `product_mapping.csv` – Product ID mapping
- `payments.csv` – Payment transaction details
- `deliveries.csv` – Delivery information

## Project Workflow

### Stage 1 – Source Data Discovery

- Loaded all source CSV datasets using Python and Pandas.
- Identified record counts, columns, and data types.
- Checked missing values and duplicate records.
- Compared website and mobile order structures.
- Identified common business keys.

### Stage 2 – Data Mapping and Integration

- Mapped website and mobile order identifiers.
- Standardized product identifiers using product mapping.
- Matched mobile customers using mobile numbers.
- Standardized date formats and column structures.
- Combined website and mobile orders into a unified dataset.
- Added a `source_system` column to identify the order source.

### Stage 3 – Data Cleaning and Transformation

- Removed confirmed duplicate records using business keys.
- Standardized mobile numbers and date formats.
- Converted price and quantity columns into numeric data types.
- Handled missing customer references and invalid product references.
- Validated payment amounts against order amounts.
- Identified orders without payment or delivery information.
- Generated data quality reports.

### Stage 4 – Central Database Development

Created a MySQL database named `ShopSphere_Ecommerce_DB`.

The database contains six major tables:

1. Customers
2. Products
3. Orders
4. Order_Items
5. Payments
6. Deliveries

Implemented primary keys, foreign keys, relationships, and indexes to maintain data integrity.

### Stage 5 – Business Data Analysis

Used SQL queries to analyze:

- Website versus mobile order performance.
- Total orders and revenue.
- Category-wise sales performance.
- Top-selling products.
- Top customers.
- Daily and monthly revenue.
- Payment methods and failed transactions.
- Delivery status and returned orders.
- City-wise customer and sales performance.
- Repeat customer behavior.

### Stage 6 – Order Reconciliation

Identified and analyzed:

- Orders without payments.
- Payments without matching orders.
- Payment amount mismatches.
- Cancelled orders with successful payments.
- Paid orders without delivery information.
- Delivered orders with cancelled order status.

### Stage 7 – Dashboard Development Using Tableau Public

Used **Tableau Public** to create an interactive sales dashboard by connecting the cleaned and exported CSV datasets.

The dashboard focuses on:

- Total sales and total orders.
- Website versus mobile sales comparison.
- Monthly revenue trends.
- Category-wise sales performance.
- Top-selling products.
- Customer and city-wise sales analysis.
- Payment status analysis.
- Delivery performance.

Interactive filters help users explore the data based on relevant business dimensions such as date, source system, city, category, and status.

## Data Visualization – Tableau Public

Tableau Public was used to convert the processed e-commerce data into meaningful visual insights.

The dashboard helps understand sales trends, customer behavior, product performance, payment activities, and delivery operations.

**Dashboard Tool:** Tableau Public

**Data Source:** Cleaned CSV datasets exported from Python and MySQL analysis.

## Project Folder Structure

```text
Day03_Ecommerce_Hackathon/
│
├── data/
│   ├── customers.csv
│   ├── products.csv
│   ├── website_orders.csv
│   ├── mobile_orders.csv
│   ├── payments.csv
│   ├── deliveries.csv
│   └── product_mapping.csv
│
├── mysql_import/
│   ├── customers_cleaned.csv
│   ├── products_cleaned.csv
│   ├── unified_orders_cleaned.csv
│   ├── payments_cleaned.csv
│   └── deliveries_cleaned.csv
│
├── notebooks/
│   └── Day03_Ecommerce_Integration.ipynb
│
├── sql/
│   └── ecommerce.sql
│
├── architecture.png
├── .gitignore
└── README.md
```

## Key Outcomes

- Integrated website and mobile e-commerce datasets into a unified structure.
- Improved data consistency through cleaning and transformation.
- Developed a centralized MySQL database.
- Performed business analysis using SQL.
- Implemented order, payment, and delivery reconciliation checks.
- Developed interactive sales visualizations using Tableau Public.
- Organized project deliverables and source code in GitHub.

## Conclusion

This project demonstrates an end-to-end data engineering workflow, starting from raw data ingestion and transformation to centralized database development, SQL-based analysis, reconciliation, and Tableau dashboard creation.

It provides a structured approach to managing multi-source e-commerce data and converting raw transactional information into meaningful business insights.

---

**Project:** ShopSphere – E-Commerce Data Integration Challenge  
**Domain:** Data Engineering and Business Intelligence  
**Data Visualization:** Tableau Public  
**Database:** MySQL  
**Programming:** Python  
**Version Control:** GitHub

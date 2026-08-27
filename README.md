# -Brazilian-olist-sales-analytics-postgresql-powerbi
End-to-end e-commerce sales analytics using PostgreSQL, SQL, Power BI and DAX.
1. Project Overview

This is an end-to-end E-Commerce Sales Analytics and Business Intelligence project developed using PostgreSQL, SQL, Power BI, Power Query, and DAX.

The project uses the Brazilian Olist E-Commerce dataset to analyze sales performance, customer behavior, product performance, seller activity, payment methods, customer reviews, and delivery performance.

The primary objective is to transform raw e-commerce data into a structured analytical database using PostgreSQL and SQL, and then use Power BI to create an interactive dashboard for business reporting and decision-making.

2. Data Source

The project uses the Brazilian E-Commerce Public Dataset by Olist, a publicly available dataset containing approximately 100,000 e-commerce orders from 2016 to 2018.

The dataset contains multiple interconnected datasets covering:

Customer information
Customer locations
Orders and order status
Order items
Product information
Seller information
Payment details
Customer reviews
Geolocation data
Product category translations
Data Source

Dataset: Brazilian E-Commerce Public Dataset by Olist
Source: Kaggle
Data Format: CSV

The raw CSV files were imported into PostgreSQL, where the data was structured, cleaned, transformed, joined and prepared for analytics.

The resulting analytical data was then connected to Power BI for data modeling, DAX calculations, KPI development and dashboard visualization.

Note: Raw dataset files are not included in this repository.

3. Project Objectives

The main objectives of this project are:

Build a structured relational database using PostgreSQL.
Import and organize multiple e-commerce datasets.
Define primary keys and establish appropriate relationships.
Clean and transform raw data using SQL.
Perform joins and aggregations across multiple tables.
Create SQL views for analytical reporting.
Prepare BI-ready datasets for Power BI.
Connect PostgreSQL with Power BI.
Build an analytical data model.
Create calculated measures using DAX.
Develop meaningful business KPIs.
Build an interactive Power BI dashboard.
Analyze sales, customers, products, payments, reviews and delivery performance.
Generate business insights from the data.
4.  Part 1 — PostgreSQL & SQL
Database Development

PostgreSQL was used as the primary database management system to store and prepare the Olist e-commerce data.

The raw CSV files were imported into separate relational tables based on their business entities.

Main Tables

The database includes the following major tables:

olist_customers_dataset
olist_geolocation_dataset
olist_orders_dataset
olist_products_dataset
olist_sellers_dataset
olist_order_items_dataset
olist_order_payments_dataset
olist_order_reviews_dataset
product_category_name_translation
Database Design

Primary keys were defined to uniquely identify records within the appropriate tables.

Examples include:

customer_id — Customer table
order_id — Orders table
product_id — Products table
seller_id — Sellers table
review_id — Reviews table

Composite primary keys were used where required, such as:

order_id + order_item_id — Order Items
order_id + payment_sequential — Payments
SQL Data Preparation

SQL was used for:

Table creation
Data import
Data type definition
Primary key implementation
Foreign key relationships where applicable
Data cleaning
Handling missing values
Data transformation
Table joins
Aggregations
Conditional logic using CASE
Date and timestamp operations
Calculated fields
Analytical queries
SQL Views

BI-ready SQL views were created to simplify the Power BI data model and combine information from multiple source tables.

Examples include:

bi_sales
bi_orders
bi_product
bi_dim_product
Other analytical views used for reporting

These views provide a structured and reporting-ready layer between the PostgreSQL database and Power BI.

5.  Part 2 — Power BI

After preparing the data in PostgreSQL, the analytical views were connected to Microsoft Power BI.

Power BI was used to transform the prepared data into an interactive business intelligence dashboard.

Power BI Workflow

The Power BI process included:

Connecting Power BI to PostgreSQL.
Loading the required analytical views.
Reviewing and validating data types.
Performing additional transformations using Power Query where required.
Creating the data model.
Developing DAX measures.
Creating KPIs.
Designing interactive visualizations.
Adding slicers and filters.
Building the final dashboard.
Power Query

Power Query was used for additional data preparation and transformation where required.

This included:

Data type corrections
Column transformations
Data cleaning
Filtering
Creating calculated columns where required
Preparing data for the Power BI model
🧮 DAX & KPI Development

DAX was used to create calculated measures and business KPIs within Power BI.

Sales KPIs
Total Revenue
Total Freight
Gross Merchandise Value (GMV)
Average Order Value
Order KPIs
Total Orders
Delivered Orders
Late Orders
Customer KPIs
Total Customers
Customer order analysis
Review KPIs
Average Review Score
Positive Review Percentage
Delivery KPIs
On-Time Delivery Percentage
Late Delivery Analysis
Time-Based Analysis
Monthly sales trends
Year-over-Year (YoY) analysis where applicable

The DAX measures used in the project are also included separately in the repository for reference.

6. Dashboard Analysis

The Power BI dashboard provides an interactive view of the Olist e-commerce business.

1. Sales Performance

The sales analysis focuses on:

Revenue trends
Order trends
Sales by product category
Regional sales performance
Average Order Value
Freight performance
2. Product Analysis

Product performance is analyzed through:

Product category performance
Top-performing categories
Product-level sales
Product dimensions
Category-level comparisons
3. Customer Analysis

Customer analysis includes:

Customer distribution
Customer locations
Order activity
Customer purchasing behavior
4. Delivery Analysis

Delivery performance is analyzed using:

Delivered orders
Estimated delivery dates
Actual delivery dates
Late orders
On-time delivery performance
5. Review Analysis

Customer satisfaction is analyzed using:

Review scores
Average rating
Positive review percentage
Review distribution
6. Payment Analysis

Payment analysis includes:

Payment methods
Payment values
Installment patterns
Payment distribution

7.  End-to-End Project Workflow

The complete analytical workflow follows:

Raw Olist Dataset

↓

CSV Data Import

↓

PostgreSQL Database

↓

Table Creation & Data Structure

↓

SQL Data Cleaning & Transformation

↓

SQL Joins & Analytical Queries

↓

BI / Analytical Views

↓

Power BI Connection

↓

Power Query Transformations

↓

Data Modeling

↓

DAX Measures & KPIs

↓

Interactive Power BI Dashboard

↓

Business Analysis & Insights

8. Technologies Used
Technology	Purpose
PostgreSQL	Database management and data storage
SQL	Data cleaning, transformation and analysis
Power BI	Data visualization and dashboard development
DAX	KPI and calculated measure development
Power Query	Data transformation and preparation
CSV	Source data format
📁 Repository Structure
Olist-Sales-Analytics/
│
├── README.md
│
├── SQL/
│   └── Olist_Project_All_SQL.sql
│
├── PowerBI/
│   ├── Olist_Sales_Analytics.pbix
│   ├── DAX_Measures.txt
│   └── Power_Query_M.txt
│
└── Screenshots/
    ├── dashboard_overview.png
    ├── sales_analysis.png
    └── delivery_analysis.png
    
9.  Business Value

This project demonstrates how raw e-commerce data can be transformed into a complete Business Intelligence solution.

The analysis provides a framework for:

Monitoring sales and revenue performance
Identifying high-performing product categories
Understanding customer purchasing behavior
Analyzing regional sales performance
Monitoring delivery and logistics performance
Evaluating customer satisfaction
Understanding payment patterns
Tracking important business KPIs
Supporting data-driven business decisions


📚 Skills Demonstrated
SQL & PostgreSQL
Relational database management
Database structure
Table creation
Primary keys
Data relationships
SQL joins
Data cleaning
Data transformation
Aggregations
Conditional logic
SQL views
Analytical queries
Power BI
PostgreSQL connectivity
Data modeling
Power Query
DAX
KPI development
Interactive visualization
Slicers and filters
Dashboard development
Business intelligence reporting
Data Analytics
Sales analysis
Customer analysis
Product analysis
Delivery analysis
Review analysis
Payment analysis
KPI reporting
Business insights

10. Screen shots/Demos 
Show What Dashboard Looks Like 
Example- (https://github.com/vansh0210/-Brazilian-olist-sales-analytics-postgresql-powerbi/blob/main/power%20bi%20ss.png)


# Instacart Market Basket Analysis

## Project Overview

This project analyzes Instacart's grocery purchasing data using Python, SQL, Google BigQuery, and Power BI, covering over 33 million product purchase records from approximately 206,000 customers.

The analysis focuses on evaluating product and department performance, identifying customer purchasing behavior, examining reorder patterns, and understanding shopping trends.

An end-to-end cloud data warehouse was developed using Google BigQuery, followed by an interactive Power BI dashboard to visualize key performance indicators (KPIs) and support data-driven business decision-making.

## Project Objectives

1. **Develop a Cloud Data Warehouse** — Design and implement a dimensional data warehouse using Google BigQuery.
2. **Evaluate Product Performance** — Identify the most frequently purchased products and departments.
3. **Analyze Customer Purchasing Behavior** — Examine reorder patterns, basket sizes, and shopping periods.
4. **Develop an Interactive Dashboard** — Visualize KPIs and purchasing trends using Power BI to support business recommendations.

## Dataset Information

- **Industry:** Online Grocery Retail
- **Source:** Instacart Market Basket Analysis (Kaggle)
- **Total Customers:** 206,209
- **Total Order Records:** 3,421,083
- **Total Product Purchase Records:** 33,819,106
- **Unique Products:** 49,688
- **Departments:** 21
- **Aisles:** 134

### Dataset Tables

| Table | Records | Description |
|---|---:|---|
| orders | 3,421,083 | Customer order history and shopping information |
| order_products__prior | 32,434,489 | Historical product purchase records |
| order_products__train | 1,384,617 | Observed final-order product purchase records |
| products | 49,688 | Product information and category identifiers |
| aisles | 134 | Product aisle information |
| departments | 21 | Product department information |

## Tools & Techniques

- Python
- SQL (GoogleSQL)
- Google BigQuery
- Microsoft Power BI
- Data Preparation & Validation
- ELT (Extract, Load, Transform)
- Cloud Data Warehousing
- Dimensional Data Modeling
- Data Analysis Expressions (DAX)
- DirectQuery
- Interactive Data Visualization & Business Analysis

## Data Processing

### Data Preparation & Ingestion

- Prepared six CSV datasets for ingestion into Google BigQuery.
- Used Python to split large CSV files into smaller batches.
- Uploaded the datasets into the BigQuery raw data layer.
- Configured table schemas and verified imported record counts.

### Data Cleaning & Validation

- Checked for missing values across raw tables.
- Validated primary keys and duplicate records.
- Verified referential integrity between orders, products, aisles, and departments.
- Validated order day, order hour, order number, and reorder indicator values.
- Identified expected missing values in days since prior order for first-time orders.

### Data Transformation

- Combined historical and observed final-order product purchase records using UNION ALL.
- Integrated product, aisle, and department information using SQL joins.
- Extracted unique customer identifiers from order records.
- Prepared dimension and fact tables for analytical reporting.
- Validated record counts, duplicate keys, and relationships within the data warehouse.

## Data Warehouse Architecture

The project implements an ELT architecture using Google BigQuery as the central cloud data warehouse.

```text
Instacart CSV Dataset
         |
         v
Python Data Preparation
         |
         v
Google BigQuery - Raw Layer
(instacart_raw)
         |
         v
SQL Transformation & Modeling
         |
         v
Google BigQuery - Analytical Layer
(instacart_dw)
         |
         v
Power BI - DirectQuery
         |
         v
Interactive Business Intelligence Dashboard
```

### Dimensional Data Modeling

A snowflake-like dimensional model was developed to support analytical queries and business intelligence reporting.

| Table | Type | Records |
|---|---|---:|
| dim_customer | Dimension | 206,209 |
| dim_order | Dimension | 3,421,083 |
| dim_product | Dimension | 49,688 |
| fact_order_products | Fact | 33,819,106 |

The fact table contains product-level purchase records, while dimension tables provide customer, order, product, aisle, and department information.

## Dashboard Preview

![Instacart Power BI Dashboard](dashboard/Instacart_Market_Basket_Analysis.jpg)

The interactive Power BI dashboard includes:

- Total Orders, Total Product Purchases, Total Customers, Reorder Rate, and Average Basket Size KPIs
- Top 5 Most Purchased Products
- Top 5 Departments by Product Purchases
- Order Distribution by Day of Week
- Order Distribution by Hour of Day
- Purchase Distribution by Reorder Status
- Top 5 Departments by Reorder Rate
- Interactive Department and Day of Week slicers

## Key Findings

### Overall Purchasing Performance

- **Total Orders:** Approximately 3.35 million orders with product purchase records
- **Total Product Purchases:** Approximately 33.82 million
- **Total Customers:** 206,209
- **Reorder Rate:** 59.01%
- **Average Basket Size:** 10.11 products per order

### Product Performance

- Banana was the most frequently purchased product, with 491,291 purchases.
- Bag of Organic Bananas ranked second, with 394,930 purchases.
- Four of the five most frequently purchased products were organic products.
- All five leading products belonged to the Produce department.

### Department Performance

- Produce generated the highest purchase volume at approximately 9.89 million, representing 29.24% of total product purchases.
- Dairy Eggs ranked second with approximately 5.63 million purchases.
- Produce and Dairy Eggs collectively accounted for approximately 45.89% of total product purchases.
- Snacks, Beverages, and Frozen completed the top five departments.

### Customer Reorder Behavior

- Repeat purchases accounted for 59.01% of total product purchases, representing approximately 19.96 million purchase records.
- First-time product purchases accounted for 40.99%, representing approximately 13.86 million purchase records.
- Dairy Eggs recorded the highest department reorder rate at 67.02%.
- Beverages and Produce also demonstrated strong reorder rates at 65.37% and 65.05%, respectively.

### Shopping Patterns

- Day 0 recorded the highest order volume at approximately 585,240 orders, followed by Day 1.
- Day 4 recorded the lowest order volume at approximately 417,170 orders.
- Shopping activity peaked at 10 AM and remained relatively strong throughout the afternoon.
- Order activity gradually declined during the evening.

The dashboard displays weekday names using an assumed mapping of Day 0 to Sunday.

### Basket Composition

- Customers purchased an average of 10.11 products per order.
- The strong purchase volume and reorder rates of essential grocery categories indicate opportunities for product bundling, personalized recommendations, and repeat-purchase strategies.

## Business Recommendations

1. **Optimize Product Availability:** Prioritize inventory planning and product availability for high-demand departments, particularly Produce and Dairy Eggs.
2. **Strengthen Repeat-Purchase Strategies:** Implement personalized product recommendations and reorder reminders for frequently repurchased grocery products.
3. **Improve Operational Planning:** Allocate staffing, inventory, and order fulfillment resources based on peak shopping days and hours.
4. **Enhance Cross-Selling Opportunities:** Test complementary product recommendations and grocery bundles to encourage larger basket sizes and improve the customer shopping experience.

## Project Files

- [BigQuery SQL Script](sql/instacart_script.sql)
- [Python Orders Splitting Script](python/split_orders.py)
- [Python Prior Order Products Splitting Script](python/split_order_products_prior.py)
- [Power BI Dashboard Files](dashboard/Instacart_Market_Basket_Analysis.pbix)
- [Project Presentation](presentation/Instacart_Market_Basket_Presentation.pdf)
- [Dashboard Preview](dashboard/Instacart_Market_Basket_Analysis.jpg)

The Power BI project uses DirectQuery with Google BigQuery. Appropriate database access is required to interact with the original Power BI report, while the dashboard PDF and preview image are available for independent viewing.

## Data Source

**Source:** [Instacart Market Basket Analysis — Kaggle](https://www.kaggle.com/competitions/instacart-market-basket-analysis/data)

## Author

**Dwinda Ayu Prihantini**  
Data Analytics Portfolio Project  
**GitHub:** [@dwindaayu](https://github.com/dwindaayu)

This project was developed for portfolio and educational purposes to demonstrate cloud data warehousing, SQL-based data transformation, dimensional data modeling, business intelligence reporting, and data-driven decision-making.

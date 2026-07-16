# E-Commerce Executive Insights & Profitability Dashboard (End-to-End Data Project)

## 📌 Project Overview
This project demonstrates an end-to-end data analytics pipeline using **Excel, MySQL Workbench, and Power BI**. The objective is to transform a large flat-file e-commerce dataset into a clean relational database, manage data pipelines via SQL, and build a high-impact, widescreen executive dashboard to track cross-functional business metrics.

## 🛠️ Tech Stack & Tools
- **Data Inspection & Feature Engineering:** Microsoft Excel
- **Database Management & ETL Staging:** MySQL Workbench (SQL)
- **Data Modeling & Executive Visualization:** Power BI Desktop

## 📐 Database Architecture (Schema)
To optimize analytics performance and eliminate data redundancy, the staging database was normalized into a **Star Schema**:
1. `Customers` (Dimension Table - Demographic traits, membership tiers, and CLV profiles)
2. `Products` (Dimension Table - Categories, subcategories, brands, and base unit pricing)
3. `Sales_Orders` (Fact Table - Core transactional logs containing quantities, discount splits, shipping/tax overheads, and calculated profitability metrics)

## 🚀 Step-by-Step Implementation
1. **Data Wrangling (Excel):** Standardized dates into standard formats, validated uniqueness, and generated calculated flags for holiday seasons and high-value orders.
2. **Database Schema Setup (MySQL):** Declared structured tables with strict Primary & Foreign key constraints; managed deduplication using SQL analytical window functions.
3. **Widescreen Data Modeling (Power BI):** Maintained active 1:M relationships across the schema and authored key metrics using DAX aggregations.
4. **Dashboard Optimization:** Formatted a responsive dark-theme environment with grouped KPI tiles, monthly revenue/profit timelines, seasonal matrix performance trackers, and customer segment charts.

## 📥 Project Deliverables in Repository
- `/data`: Source transaction records.
- `/sql_scripts`: Complete DDL scripts for table creation and ETL processing.
- `/powerbi_dashboard`: The final optimized `.pbix` dashboard file.

# SQL Data Warehouse and Analytics Project #2

Welcome to the **SQL Data Warehouse and Analytics repository #2**! 🚀

This project demonstrates a comprehensive data warehousing and analytics solution, from building a data warehouse to generating actionable insights. Designed as a portifolio project, it highlights industry best practices in data engineering and analytics.

---

## 📖 Project Overview

This project involves:

  1. **Data Architecture**: Designing a modern data warehouse using **medallion architecture** Bronze, Silver and Gold layers.
                            **Bronze Layer**: Stores raw data as-is from the source systems. Data is ingested from CSV Files into SQL Server Database.
                            **Silver Layer**: This layer includes data cleansing, standardization, and normalization processes to prepare data for analysis.
                            **Gold Layer**: Houses business-ready data modeled into a star schema required for reporting and analytics.
  <img width="1405" height="744" alt="image" src="https://github.com/user-attachments/assets/efff7410-ae4a-4a38-810d-8e343b009b5e" />
  
  2. **ETL Pipelines**: Extracting, transforming, and loading data from source systems into the warehouse.
  3. **Data Modeling**: Developing fact and dimension tables optimized for analytical queries.
  4. **Analytics & Reporting**: Creating SQL-based reports and dashboards for actionable insights.

---

## 📁 Repository structure

```
[sql-data-warehouse-project-2]/
├── 01_datasets/    [the source files the project loads]
├── 02_docs/        [the requirements, the diagrams and the notes]
├── 03_scripts/             [the project scripts]
│   ├── init_database.sql   [creates the database]
│   ├── bronze/             [loads the raw files]
│   ├── silver/             [cleans and prepares the data]
│   └── gold/               [builds the tables for analysis]
└── 04_tests/               [checks the quality of the silver and gold data]
└── README.md
```
---

## 🚀 Project Requirements
### Building the Data Warehouse (Data Engineering)
🛠️**Objective** 

Develop a modern data warehouse using SQL Server to consolidate sales data, enabling analytical reporting and informed decision-making.
Specifications

   1. **Data Sources**: Import data from one source system provided as CSV files.
   2. **Data Quality**: Cleanse and resolve data quality issues prior to analysis.
   3. **Scope**: Focus on the largest dataset only; Historization of data is not required.
   4. **Documentation**: Provide clear documentation of the data model to support both business stakeholders and analytics teams.

### 🎯 BI: Analytics & Reporting (Data Analytics)
**Objective**

Develop SQL-based analytics to deliver detailed insights into:

  **Customer Behavior**
  **Product Performance**
  **Sales Trends**

These insights empower stakeholders with key business metrics, enabling strategic decision-making.

**Tools:** [list]

---

## ▶️ How to run it

1. Install [software and version].
2. Load the data from `01_datasets/`.
3. Run the files in `02_scripts/` in order.

---

## 🙏 Credits

Based on [SQL Data Warehouse] by Baraa Khatib Salkini. 

[![Built with Data With Baraa](https://img.shields.io/badge/Built_with-Data_With_Baraa-F5B301?style=for-the-badge)](https://github.com/DataWithBaraa/sql-data-warehouse-project)

**What I added or changed:** I used the structure of the project, applying it to a whole new dataset. 

---

## 🛡️ License

This project is licensed under [MIT License](LICENSE). You are free to use, modify, and share this project with proper attribution.

---

## 👋 About me

Hi there! I'm **Marcelle Martins**. I'm a data analyst and lawyer, exploring the wonderful world of data! [LinkedIn.](https://www.linkedin.com/in/marcelle-martins-lemes/)

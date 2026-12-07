# Pharmaceutical Sales & Inventory Analytics

## Project Overview

This project focuses on analysing pharmaceutical sales transaction data to identify product-level sales patterns, monthly trends, invoice activity, and other useful business insights.

The project uses a pharmaceutical dataset containing transaction records from **January to December 2015**. It demonstrates how data analytics tools can be applied to pharmaceutical business data to support data-driven decision-making and reporting.

The project follows an end-to-end data analytics workflow, from data inspection and cleaning to SQL analysis, Python-based analysis, and dashboard development.

## Dataset Information

**Dataset:** `pharma_sales_product_2015.csv`

**Initial dataset size:**
- Total records: 22,800
- Total columns: 8
- Date range: 1 January 2015 – 31 December 2015
- Unique product identifiers: 873
- Unique invoice numbers: 2,956

### Dataset Columns

| Column | Description |
|---|---|
| InvoiceNo | Invoice identification number |
| InvoiceDate | Date of the transaction |
| ProductNo | Product identification number |
| Quantity | Quantity recorded in the transaction |
| Unit | Unit of measurement |
| ProductName | Name of the pharmaceutical product |
| PackSize | Product pack-size information |
| ChemicalName | Chemical or generic name of the product |

*Note: Column meanings are based on the available field names and dataset structure.*

## Project Objectives

- Analyse pharmaceutical sales transaction data.
- Identify top-selling products based on quantity.
- Examine monthly sales quantity trends.
- Understand invoice and product distribution.
- Identify data-quality issues and handle them appropriately.
- Develop SQL queries for business analysis.
- Use Python for data cleaning and exploratory data analysis.
- Build interactive dashboards for reporting.
- Present analytical findings through business-oriented insights.

## Tools and Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Initial data inspection and cleaning |
| MySQL | Data storage, querying, and analysis |
| Python | Data cleaning and exploratory data analysis |
| Pandas | Data manipulation and analysis |
| NumPy | Numerical operations |
| Matplotlib / Seaborn | Data visualization |
| Power BI | Interactive business intelligence dashboard |
| Tableau | Data visualization and dashboard development |
| GitHub | Project documentation and portfolio presentation |

## Project Workflow

### 1. Data Understanding and Inspection
- Imported the original CSV dataset.
- Examined column names and data types.
- Checked missing values and duplicate records.
- Inspected date formats and inconsistent text values.

### 2. Data Cleaning
- Investigated duplicate transaction records.
- Checked date-format consistency.
- Examined missing and invalid values.
- Investigated corrupted text entries.
- Reviewed inconsistent product information.

### 3. SQL Analysis
Using MySQL, the project explores:

- Total quantity recorded.
- Number of unique products.
- Total number of invoices.
- Top 10 products by quantity.
- Monthly quantity trends.
- Product-level transaction patterns.

### 4. Python Analysis
Planned analysis using Pandas and NumPy includes:

- Data validation and cleaning.
- Exploratory data analysis (EDA).
- Product performance analysis.
- Monthly trend analysis.
- Statistical summaries.
- Data visualization.

### 5. Dashboard Development
Planned dashboards in Power BI and Tableau will present:

- Total quantity recorded.
- Total invoices.
- Unique products.
- Top-performing products.
- Monthly quantity trends.
- Product and chemical-level analysis.

## Key Data Quality Observations

Initial inspection identified the following issues:

- Duplicate records were present.
- Some text fields contained question marks, indicating possible encoding problems.
- Some product identifiers were associated with multiple units.
- The date field requires validation during SQL import and analysis.

These issues are being investigated before final analytical conclusions are drawn.

## Important Limitations

The dataset does not contain:
- Product selling prices.
- Purchase costs.
- Profit margins.
- Inventory or stock balances.
- Supplier details.
- Batch numbers.
- Expiry dates.

Therefore, this project focuses on **transaction quantities and product-level sales patterns**. Revenue, profit, stock availability, and expiry-risk analysis cannot be reliably performed using the available data.

## Repository Structure

```text
Pharmaceutical-Sales-Analytics/
│
├── Dataset/
│   └── pharma_sales_product_2015.csv
│
├── Excel/
│   └── data_inspection.xlsx
│
├── SQL/
│   ├── table_creation.sql
│   ├── data_cleaning.sql
│   └── sales_analysis.sql
│
├── Python/
│   └── pharmaceutical_sales_analysis.ipynb
│
├── PowerBI/
│   └── pharmaceutical_sales_dashboard.pbix
│
├── Tableau/
│   └── pharmaceutical_sales_dashboard.twbx
│
└── README.md
```

*The folder structure represents the planned repository organization. Add files as they are created.*

## Project Status

**In Progress**

| Project Component | Status |
|---|---|
| Dataset inspection | Completed |
| Excel preparation | Completed |
| MySQL database and table creation | Completed |
| SQL data import validation | In progress |
| SQL data cleaning | In progress |
| SQL business analysis | In progress |
| Python EDA | Pending |
| Power BI dashboard | Pending |
| Tableau dashboard | Pending |
| Final insights and documentation | Pending |

## Expected Learning Outcomes

Through this project, I aim to demonstrate practical skills in:

- Data cleaning and preprocessing.
- Relational database management.
- SQL querying and aggregation.
- Python-based data analysis.
- Exploratory data analysis.
- Business intelligence and dashboard development.
- Translating raw data into meaningful business insights.

## Author

**Pharmaceutical Sales & Inventory Analytics Project**

A practical data analytics portfolio project focused on pharmaceutical transaction data and business intelligence.

---

*This project is developed for educational and portfolio purposes.*

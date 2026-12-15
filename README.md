# Multi-Cloud FinOps Analysis

## Project Overview

This project focuses on analyzing multi-cloud billing and cost data across AWS, Microsoft Azure and Oracle Cloud Infrastructure (OCI).

The objective is to assess cloud expenditure, identify cost patterns, examine negative billing records, perform data quality checks and build an interactive dashboard to present meaningful insights.

The project uses a combination of Excel, Python, MySQL, SQL and Power BI to demonstrate an end-to-end data analytics workflow.

## Project Objectives

- Analyze cloud expenditure across multiple cloud providers.
- Perform data quality assessment and validation.
- Identify missing values, duplicate records and unusual cost values.
- Compare Billed Cost and Effective Cost.
- Analyze service-level and region-level expenditure.
- Investigate negative billing records.
- Develop an interactive Power BI dashboard.

## Dataset

- Dataset: FOCUS 1.0 sample dataset
- Records: 10,000
- Original columns: 44
- Cloud providers: AWS, Microsoft and Oracle
- Billing period coverage: September–October 2024

The dataset was examined and prepared before being imported into MySQL for SQL-based analysis and Power BI visualization.

## Tools and Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Initial data inspection and quality assessment |
| Python | Data profiling, cleaning and validation |
| Pandas | Data manipulation and analysis |
| Jupyter Notebook | Python development and documentation |
| MySQL | Data storage and management |
| SQL | Business analysis and querying |
| Power BI | Interactive dashboard development |
| GitHub | Version control and project documentation |

## Project Workflow

### 1. Excel – Initial Data Assessment
- Inspected the dataset structure and records.
- Checked missing values across columns.
- Performed duplicate record checks.
- Examined numerical fields and calculated overall costs.
- Prepared a Data Quality Assessment summary.

### 2. Python – Data Profiling and Cleaning
- Loaded and examined the original dataset using Pandas.
- Identified genuine blanks and literal NULL values separately.
- Checked data types and converted selected numerical columns.
- Analyzed missing values, negative costs and extreme values.
- Examined the relationship between Billed Cost and Effective Cost.
- Preserved the original dataset and created a separate cleaned dataset.

### 3. MySQL and SQL – Data Analysis
- Created the MySQL database and imported 10,000 cleaned records.
- Performed basic and advanced SQL analysis.
- Analyzed provider-wise, service-wise and region-wise expenditure.
- Investigated negative billing records.
- Used aggregation, GROUP BY, CASE, CTEs, window functions and ranking functions.

### 4. Power BI – Interactive Dashboard
Developed a four-page interactive dashboard:

1. **Executive Overview:** Overall cost KPIs, provider comparison, top services and regions.
2. **Billing Analysis:** Charge category analysis, negative costs and billed versus effective cost comparison.
3. **Cost Analysis:** Service expenditure, average costs and provider-level comparisons.
4. **Detailed Analysis:** Service-level cost breakdown and provider contribution percentages.

Provider slicers allow users to explore the data interactively.

## Key Findings

- Total Billed Cost: 151.4301
- Total Effective Cost: 101.3619
- Total Records: 10,000
- Duplicate Records: 0
- Negative Billed Cost Records: 193
- Billed Cost and Effective Cost correlation: 0.9900

### Provider-wise Billed Cost

| Provider | Billed Cost |
|---|---:|
| AWS | 112.1662 |
| Microsoft | 34.0750 |
| Oracle | 5.1889 |

### Additional Observations

- AWS accounts for the largest share of billed expenditure in this dataset.
- Amazon Elastic Compute Cloud is the highest billed service.
- US East (N. Virginia) is the highest billed region.
- Negative billing values were retained rather than removed because they may represent meaningful billing adjustments.
- Resource-level analysis was limited by missing or unavailable resource names in parts of the dataset.

*Note: The dataset contains 9,998 records from September 2024 and only 2 records from October 2024.*

## Repository Structure

```text
multi-cloud-finops-analysis/
│
├── excel/
│   ├── Multi_Cloud_FinOps_Analysis.xlsx
│   └── README.md
│
├── python/
│   ├── FinOps_Data_Analysis.ipynb
│   └── README.md
│
├── sql/
│   ├── 01_Basic_SQL_Analysis.sql
│   ├── 02_Advanced_SQL_Analysis.sql
│   └── README.md
│
└── powerbi/
    ├── Multi_Cloud_FinOps_Dashboard.pbix
    └── README.md
```

## Project Outcome

This project demonstrates an end-to-end data analytics workflow, covering data quality assessment, data cleaning, database management, SQL analysis and interactive business intelligence reporting.

It provided practical experience in working with real-world-style cloud billing data and converting raw data into structured analysis and visual insights.

---

**Technologies:** Excel | Python | Pandas | MySQL | SQL | Power BI | GitHub

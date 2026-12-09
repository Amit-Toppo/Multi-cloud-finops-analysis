# SQL Analysis – Multi-Cloud FinOps Project

## Objective
To perform SQL-based analysis of the cleaned multi-cloud billing dataset using MySQL and identify cost patterns, provider-wise expenditure, service-level spending, and billing adjustments.

## Database
- Database: `multi_cloud_finops`
- Table: `finops_clean`
- Records: 10,000
- Columns: 44
- SQL Environment: MySQL 8.0

## Analysis Performed

### 1. Basic SQL Analysis
- Overall billing and effective cost calculations.
- Provider-wise cost analysis.
- Top services and regions by expenditure.
- Charge category analysis.
- Negative billing cost analysis.
- Billing period analysis.
- Comparison of billed and effective costs.

### 2. Advanced SQL Analysis
- Record-level cost difference calculations.
- Identification of significant cost differences.
- Cost comparison using CASE statements.
- Top resources and services by provider.
- Service contribution percentages using CTEs and window functions.
- Service rankings using RANK() and DENSE_RANK().
- Negative cost analysis by provider, service, and charge category.
- Average cost per record.

### 3. Data Validation
- Verified 10,000 records and 10,000 unique IDs.
- Confirmed 44 columns.
- Reconciled total BilledCost and EffectiveCost with previous analysis.
- Verified 193 negative BilledCost records.
- Confirmed no missing values in BilledCost and EffectiveCost.

## Key Findings
- AWS contributed the highest total BilledCost.
- Amazon Elastic Compute Cloud was the highest-cost service overall.
- US East (N. Virginia) had the highest regional expenditure.
- Negative BilledCost values were present across all three providers.
- Resource-level analysis was limited by unavailable resource names in the AWS and Oracle records.

## Tools Used
- MySQL 8.0
- MySQL Workbench
- SQL (CTEs, CASE statements, aggregate functions, subqueries, and window functions)
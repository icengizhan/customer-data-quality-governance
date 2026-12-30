# Customer Data Quality & Governance Assessment

## Project Overview

This project focuses on assessing customer data quality and demonstrating fundamental data governance practices using Microsoft SQL Server and Power BI.

A fictional customer dataset containing 20 records was created to identify data quality issues, define validation rules, establish data ownership, and monitor data quality performance.

The project was further enhanced with SQL-based automation to support recurring data quality assessments and automatic issue detection.

## Project Objectives

- Identify customer data quality issues.
- Evaluate data using data quality dimensions.
- Define business rules and database validation constraints.
- Establish data ownership and responsibilities.
- Create a RACI matrix for governance processes.
- Automate data quality assessments using SQL Stored Procedures.
- Detect new data quality issues automatically.
- Prevent duplicate active issue records.
- Monitor data quality results through a Power BI dashboard.

## Tools & Technologies

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- Power BI Desktop
- Microsoft Excel / LibreOffice Calc
- SQL Stored Procedures
- GitHub

## Data Quality Dimensions

| Dimension | Description |
|---|---|
| Completeness | Identifying missing customer information |
| Validity | Checking email formats and customer status values |
| Uniqueness | Detecting potential duplicate customer profiles |
| Consistency | Standardizing city names |
| Accuracy | Highlighting the need for verification against authoritative sources |

## Key Findings

- Customer data completeness rate: **90%**
- Email validity rate: **95%**
- Uniqueness pass rate: **95%**
- City consistency rate: **100%**
- Customer status validity rate: **95%**
- Total identified data quality issues: **6**
- Open data quality issues: **5**

*Note: Accuracy could not be fully verified because no authoritative reference dataset was available. The accuracy-related automated check currently identifies future registration dates as a plausibility check.*

## Data Governance Components

The project includes:

- Data Dictionary
- Data Quality Rules
- Data Quality Issues and Remediation Actions
- Data Ownership Structure
- RACI Matrix
- Database Validation Constraints
- Data Quality Assessment Report

## Setup Instructions

1. Open `CustomerDataGovernance_Full_Script.sql` in SQL Server Management Studio (SSMS).
2. Execute the script to create the database, tables, constraints, and sample data.
3. Open `Data_Quality_Automation.sql` in SSMS.
4. Execute the script to create the data quality monitoring stored procedures.
5. Run the monitoring process:

```sql
EXEC dbo.RunCustomerDataQualityMonitoring;
```

**Note:** The full setup script is intended for initial setup in a new database. Do not run it again on an already populated database.

## SQL Automation

SQL Stored Procedures were developed to automate recurring data quality monitoring activities.

The automation consists of three procedures:

1. **RunDataQualityAssessment** – Evaluates six data quality rules and updates assessment results.
2. **DetectDataQualityIssues** – Identifies new data quality issues and records remediation actions.
3. **RunCustomerDataQualityMonitoring** – Executes the assessment and issue detection processes in sequence.

The issue detection procedure also checks for existing open or in-progress issues to prevent repeated active issue records.

To run the complete monitoring process:

```sql
EXEC dbo.RunCustomerDataQualityMonitoring;
```

Automation script: `Data_Quality_Automation.sql`

## Power BI Dashboard

The dashboard provides an overview of customer data quality, issue distribution, priorities, customer statuses, and rule evaluation results.

![Power BI Dashboard Preview](dashboard-preview.png)

## Repository Structure

- `CustomerDataGovernance_Full_Script.sql` – Database schema and sample data
- `Data_Quality_Automation.sql` – Automated data quality monitoring procedures
- `Customer_Data_Quality_Dashboard.pbix` – Power BI dashboard
- `Customer_Data_Governance_Assessment_Report.pdf` – Assessment report
- `Customer_Data_Governance_Assessment_Report.odt` – Editable assessment report
- `Data_Dictionary.xlsx` – Customer data dictionary
- `dashboard-preview.png` – Dashboard preview

## Disclaimer

All customer records used in this project are fictional and created for educational and portfolio purposes.

## Conclusion

This project demonstrates practical experience in SQL-based data quality assessment, automated monitoring, data governance documentation, issue management, business rules, data ownership, and Power BI reporting.

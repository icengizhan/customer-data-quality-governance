# Customer Data Quality & Governance Assessment

## Project Overview

This project focuses on assessing customer data quality and demonstrating fundamental data governance practices using SQL Server and Power BI.

A fictional customer dataset containing 20 records was created to identify data quality issues, define validation rules, assign data ownership, and monitor data quality performance.

## Project Objectives

- Identify customer data quality issues.
- Evaluate data using data quality dimensions.
- Define business rules and validation constraints.
- Establish data ownership and responsibilities.
- Create a RACI matrix for governance processes.
- Monitor data quality results through a Power BI dashboard.

## Tools & Technologies

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- Power BI Desktop
- Microsoft Excel / LibreOffice Calc
- GitHub

## Data Quality Dimensions

The project evaluates the following dimensions:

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

*Note: Accuracy could not be fully verified because no authoritative reference dataset was available.*

## Data Governance Components

The project includes:

- Data Dictionary
- Data Quality Rules
- Data Quality Issues and Remediation Actions
- Data Ownership Structure
- RACI Matrix
- Database validation constraints
- Data Quality Assessment Report

## Power BI Dashboard

The dashboard provides an overview of customer data quality, issue distribution, priorities, customer statuses, and rule evaluation results.
![Power BI Dashboard Preview](dashboard-preview.png)

## Repository Structure

- `CustomerDataGovernance_Full_Script.sql` – Database schema and sample data
- `Customer_Data_Quality_Dashboard.pbix` – Power BI dashboard
- `Customer_Data_Governance_Assessment_Report.pdf` – Final assessment report
- `Customer_Data_Governance_Assessment_Report.odt` – Editable report
- `Data_Dictionary.xlsx` – Customer data dictionary

## Disclaimer

All customer records used in this project are fictional and created for educational and portfolio purposes.

## Conclusion

This project demonstrates practical experience in SQL-based data quality assessment, data governance documentation, issue management, business rules, and Power BI reporting.

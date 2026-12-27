# Bank Loan Analysis & Reporting Dashboard

## 1. Project Overview

The **Bank Loan Analysis & Reporting Dashboard** is an end-to-end data analytics project developed using Microsoft SQL Server and Tableau. The project focuses on analysing bank loan application data, evaluating loan portfolio performance, identifying lending trends, and generating actionable business insights through SQL queries and interactive dashboards.

The objective is to help business stakeholders understand loan applications, funded amounts, repayment performance, borrower risk indicators, and overall portfolio quality.

## 2. Business Objectives

- Analyse overall loan application performance.
- Monitor total loan applications and funded amounts.
- Evaluate the amount received from borrowers.
- Identify good loans and bad loans.
- Analyse loan distribution by purpose, grade, state, term, and employment length.
- Understand monthly and year-to-date loan trends.
- Monitor average interest rates and debt-to-income ratios.
- Provide business insights through interactive dashboards.

## 3. Tools & Technologies

| Tool | Purpose |
|---|---|
| Microsoft SQL Server | Data storage and querying |
| SQL | Data extraction, transformation and analysis |
| Tableau | Interactive dashboard development |
| Excel / CSV | Dataset handling |
| GitHub | Project documentation and version control |

## 4. Dataset Overview

The project uses a bank loan dataset containing loan application and borrower-related information.

Key fields analysed include:

- Loan ID
- Issue Date
- Loan Amount
- Funded Amount
- Amount Received
- Loan Status
- Interest Rate
- Debt-to-Income Ratio (DTI)
- Loan Grade
- Loan Purpose
- Employment Length
- Home Ownership
- State

*The exact dataset schema and source should be verified against the uploaded project dataset.*

## 5. Key Performance Indicators (KPIs)

The dashboard presents the following KPIs:

| KPI | Dashboard Value |
|---|---:|
| Total Loan Applications | 38.6K |
| Total Funded Amount | $435.8M |
| Total Amount Received | $473.1M |
| Average Interest Rate | 12.0% |
| Average DTI | 13.3% |
| Good Loans | 86.2% |
| Bad Loans | 13.8% |

*These figures represent the results displayed in the project dashboard and are not verified real-world banking statistics.*

## 6. SQL Analysis

SQL Server was used to perform data exploration and business analysis.

### Analysis Areas

- Total loan application analysis.
- Month-to-date (MTD) and previous-month comparison.
- Month-over-month (MoM) growth analysis.
- Total funded amount and amount received.
- Good loan vs. bad loan classification.
- Loan status analysis.
- Interest rate analysis.
- Debt-to-income ratio analysis.
- State-wise loan distribution.
- Loan purpose analysis.
- Loan grade and sub-grade analysis.
- Term-wise loan analysis.
- Employment length and home ownership analysis.

### SQL Concepts Used

- SELECT, WHERE and ORDER BY
- GROUP BY and HAVING
- Aggregate functions
- CASE statements
- JOIN operations
- Subqueries
- Common Table Expressions (CTEs)
- Date functions
- Window functions
- Conditional aggregation

## 7. Tableau Dashboard

The project contains three dashboard sections.

### A. Summary Dashboard

Provides an overview of the loan portfolio through key performance indicators, including total applications, funded amount, received amount, average interest rate, and average DTI.

### B. Overview Dashboard

Provides detailed visual analysis of:

- Monthly loan application trends.
- State-wise loan distribution.
- Loan purpose distribution.
- Loan term analysis.
- Employment length analysis.
- Home ownership distribution.

### C. Details Dashboard

Provides detailed loan-level information to support deeper analysis and exploration of individual loan records.

## 8. Key Business Insights

Based on the dashboard results:

- The dashboard records approximately 38.6K loan applications.
- Total funded amount is approximately $435.8M.
- Total amount received is approximately $473.1M.
- Good loans account for approximately 86.2% of applications.
- Bad loans account for approximately 13.8% of applications.
- Average interest rate is approximately 12.0%.
- Average debt-to-income ratio is approximately 13.3%.

These metrics help stakeholders understand portfolio composition, lending activity, and borrower risk indicators.

## 9. Repository Structure

```text
Bank-Loan-Analysis-Reporting-Dashboard/
│
├── Dataset/
│   └── bank_loan_data.csv
│
├── SQL/
│   └── Bank_Loan_Analysis_Queries.sql
│
├── Tableau/
│   └── Bank_Loan_Dashboard.twbx
│
├── Screenshots/
│   ├── Summary_Dashboard.png
│   ├── Overview_Dashboard.png
│   └── Details_Dashboard.png
│
└── README.md
```

## 10. Business Value

This project demonstrates how SQL and Tableau can be combined to transform raw loan data into meaningful business intelligence.

It supports:

- Loan portfolio monitoring.
- Business performance measurement.
- Risk indicator analysis.
- Trend identification.
- Data-driven decision-making.
- Interactive reporting for stakeholders.

## 11. Skills Demonstrated

- SQL querying and business analysis.
- Data exploration and aggregation.
- KPI development.
- Financial data analysis.
- Dashboard development.
- Data visualization.
- Business intelligence reporting.
- Analytical problem-solving.

## 12. Author

**Vijay Tiwari**

Aspiring Data Analyst | Business Analyst

**Technical Skills:** SQL, Microsoft SQL Server, Tableau, Power BI, Excel, Python.

---

⭐ If you find this project useful, feel free to explore the repository and share your feedback.

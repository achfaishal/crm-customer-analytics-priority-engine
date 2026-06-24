# CRM Customer Analytics: Churn Risk, Revenue at Risk, and Priority Engine

## Project Overview

This project analyzes CRM customer data to identify churn risk, revenue at risk, and priority customers for CRM follow-up.

The project was built using SQL in Google BigQuery and visualized in Looker Studio. The final output is an actionable CRM dashboard that helps the business decide which customers should be contacted first, why they should be prioritized, and what action should be taken.

## Business Problem

The business has a CRM customer base, but the CRM team cannot manually follow up with every customer at the same priority level. Without a clear prioritization system, high-value customers who are becoming inactive may be overlooked, causing preventable revenue loss.

This project helps answer three main business questions:

1. Which customers are most likely to churn?
2. How much historical revenue is exposed to churn risk?
3. Which customers should the CRM team contact first?

## Dataset

The dataset used in this project is an anonymized CRM customer dataset provided as part of a Data Analyst case study / technical assessment.

The raw data contains customer profile, transaction history, product purchased, total order, total spend, AOV, CS owner, payment method, and CRM notes.

The raw dataset is not included in this repository because it contains sensitive customer information.

## Tools

- Google BigQuery
- SQL
- Looker Studio
- PowerPoint
- GitHub
- Visual Studio Code

## Data Pipeline

```text
Raw CRM Data
↓
Data Cleaning
↓
Data Quality Validation
↓
Customer Analysis Table
↓
Looker Studio Dashboard
↓
Business Insights and Recommendations
```

SQL scripts:

| Step | File | Description |
|---|---|---|
| 1 | `sql/01_crm_eda_1_clean.sql` | Cleans and standardizes raw CRM data |
| 2 | `sql/02_crm_eda_2_validasi.sql` | Validates cleaned CRM data quality |
| 3 | `sql/03_crm_analyst.sql` | Builds final customer analysis table |

## Methodology

The analysis process consists of:

1. Data cleaning and standardization.
2. Data quality validation.
3. Customer-level metric creation.
4. RFM scoring.
5. Churn risk segmentation using overdue ratio.
6. CRM intent classification from CRM notes.
7. Priority engine development.
8. Dashboard visualization.
9. Business insight and recommendation development.

## Key Results

| Metric | Result |
|---|---:|
| Valid Customers | 2,000 |
| Historical Revenue | Rp2.17B |
| High + Critical Risk Customers | 588 |
| High + Critical Risk Share | 29.4% |
| P1 Customers | 499 |
| Estimated P1 Next-Order Opportunity | Rp112M |

## Dashboard

Looker Studio dashboard:

[Open Dashboard](https://datastudio.google.com/reporting/8e09c05a-7a4e-478c-8d26-2baf28a34b6f/page/tEnnC)

## Dashboard Preview

![Dashboard Overview](asset/dashboard_overview.png)

![Churn Risk Distribution](asset/churn_risk_distribution.png)

![Priority Engine](asset/priority_engine.png)

![Revenue at Risk](asset/revenue_at_risk.png)

## Key Insights

### 1. The database is valid, but retention risk is significant

The cleaned dataset contains 2,000 valid customer records with no critical data quality issue. However, 588 customers, or 29.4% of the customer base, are categorized as High or Critical Risk.

This means the main business issue is not data quality. The main issue is customer retention.

### 2. High Value at Risk is the most important revenue exposure segment

The High Value at Risk segment contributes the largest historical revenue exposure. These customers have high historical value but are showing inactivity signals.

This segment should become the main focus for CRM win-back campaigns.

### 3. The priority engine converts analysis into action

The priority engine narrows 2,000 customers into 499 P1 customers. These customers should become the main daily follow-up queue for the CRM team.

### 4. Product strategy should separate retention and upsell

Yacona is the main revenue driver and should be used for repeat-order campaigns. Paket Yacona + Teacona has strong AOV potential and should be used for upsell and bundling campaigns.

### 5. CS workload analysis supports daily CRM execution

The dashboard helps identify which CS owner handles the highest number of P1 customers, allowing the team to manage workload and follow-up priority more effectively.

### 6. City and payment method should shape CRM messages

Jakarta and other major cities should be prioritized for localized CRM campaigns. Follow-up messages should also be adjusted based on customer payment method.

## Business Recommendations

1. Build a daily P1 follow-up queue.
2. Prioritize High Value at Risk customers for win-back campaigns.
3. Separate product strategy between retention and upsell.
4. Use CS owner analysis for operational workload planning.
5. Localize CRM campaigns based on city and payment method.
6. Track follow-up performance using contact rate, conversion rate, recovered revenue, and CS performance.

## Limitations

- The opportunity value is estimated using historical AOV, not a machine learning prediction model.
- RFM scoring is based on relative customer ranking within the dataset.
- The analysis uses customer-level summary data, not detailed transaction-level event data.
- Campaign response and follow-up result data are not yet available.
- Churn risk is based on behavioral proxy metrics, not confirmed churn labels.
- Raw customer data is not published because it contains sensitive customer information.

## Next Steps

Future improvements:

1. Add transaction-level order history.
2. Add CRM follow-up timestamp and response status.
3. Track repeat-order conversion after follow-up.
4. Evaluate campaign effectiveness by segment.
5. Refine churn risk thresholds using actual customer response.
6. Build a churn prediction model after labeled churn data is available.

## Repository Structure

```text
crm-customer-analytics-priority-engine/
│
├── README.md
├── .gitignore
├── sql/
├── data/
│   └── sample/
├── dashboard/
├── presentation/
├── docs/
├── asset/
└── scripts/
```

## Author

Achmad Faishal  
Data Analyst Portfolio Project

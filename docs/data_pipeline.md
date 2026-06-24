# Data Pipeline

This project uses a SQL-based data pipeline in Google BigQuery.

## 1. Raw CRM Data

The raw dataset contains customer-level CRM information, including customer profile, transaction history, product purchased, total order, total spend, AOV, CS owner, payment method, and CRM notes.

The raw data is not included in this repository because it contains sensitive customer information.

## 2. Data Cleaning

Script: `sql/01_crm_eda_1_clean.sql`

The cleaning process standardizes the raw CRM data by:

- Renaming columns into SQL-friendly format.
- Trimming customer names and text fields.
- Standardizing phone number format.
- Parsing first and last transaction dates.
- Converting order, quantity, spend, and AOV fields into numeric format.
- Standardizing city and province names.

Output table/view:

`crm_cleaned`

## 3. Data Quality Validation

Script: `sql/02_crm_eda_2_validasi.sql`

The validation process checks total rows, unique customers, unique phone numbers, duplicated customer ID, duplicated phone number, missing key fields, invalid phone format, invalid dates, invalid transaction sequence, invalid total order, invalid spend, invalid quantity, invalid transaction value, and AOV mismatch.

Validation result:

The cleaned dataset contains 2,000 valid customer records with no critical data quality issue.

## 4. Customer Analysis Table

Script: `sql/03_crm_analyst.sql`

The final analysis table creates customer-level CRM metrics, including recency days, purchase span days, customer age days, average purchase interval, calculated AOV, RFM score, RFM segment, churn risk, customer value tier, CRM intent, CRM priority, recommended action, and potential next-order value.

Output table/view:

`crm_customer_analysis`

## 5. Dashboard

The final table is connected to Looker Studio to create a CRM analytics dashboard that helps identify churn risk, revenue at risk, priority customers, CS workload, product opportunity, city focus, and payment method behavior.

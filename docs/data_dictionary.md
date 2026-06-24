# Data Dictionary

## Raw CRM Data

| Field | Description |
|---|---|
| Customer ID | Unique customer identifier |
| Nama Customer | Customer name |
| Nomor HP | Customer phone number |
| Alamat | Customer address |
| Kota | Customer city |
| Provinsi | Customer province |
| First Transaction | First recorded transaction date |
| Last Transaction | Last recorded transaction date |
| Produk Transaksi Terakhir | Last purchased product |
| Total Order | Total number of orders |
| Qty Pembelian Terakhir | Quantity in the last purchase |
| Total Qty Pembelian | Total quantity purchased |
| Nilai Transaksi Terakhir | Last transaction value |
| Total Spend | Total historical spend |
| AOV | Average order value from source data |
| CS Owner | Customer Service owner |
| Metode Pembayaran | Customer payment method |
| Notes CRM | CRM note or customer intent signal |

## Cleaned Data

| Field | Description |
|---|---|
| customer_id | Standardized customer identifier |
| nama_customer | Standardized customer name |
| nomor_hp | Standardized Indonesian phone number |
| alamat | Customer address |
| kota | Standardized city |
| provinsi | Standardized province |
| first_transaction | Parsed first transaction date |
| last_transaction | Parsed last transaction date |
| produk_terakhir | Last purchased product |
| total_order | Total number of orders |
| qty_pembelian_terakhir | Last purchased quantity |
| total_qty_pembelian | Total purchased quantity |
| nilai_transaksi_terakhir | Last transaction value |
| total_spend | Total historical spend |
| aov_source | AOV from source data |
| cs_owner | Customer Service owner |
| metode_pembayaran | Customer payment method |
| notes_crm | CRM notes |

## Final Analysis Table

| Field | Description |
|---|---|
| recency_days | Days since last transaction |
| purchase_span_days | Days between first and last transaction |
| customer_age_days | Days between first transaction and reference date |
| avg_purchase_interval_days | Average interval between orders |
| aov_calculated | Calculated average order value |
| r_score | Recency score |
| f_score | Frequency score |
| m_score | Monetary score |
| rfm_score | Combined RFM score |
| rfm_total_score | Total RFM score |
| recency_band | Recency band group |
| rfm_segment | Customer segment based on RFM behavior |
| churn_risk | Customer churn risk category |
| customer_value_tier | Customer value tier |
| crm_intent | Intent extracted from CRM notes |
| crm_priority | CRM follow-up priority |
| recommended_action | Recommended CRM action |
| potential_next_order_value | Estimated next-order opportunity based on historical AOV |

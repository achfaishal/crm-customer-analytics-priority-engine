CREATE OR REPLACE VIEW
  `ksb-project-499802.crm_analysis.crm_data_quality_summary` AS

WITH base AS (
  SELECT *
  FROM `ksb-project-499802.crm_analysis.crm_cleaned`
),

duplicate_customer AS (
  SELECT
    customer_id
  FROM base
  GROUP BY customer_id
  HAVING COUNT(*) > 1
),

duplicate_phone AS (
  SELECT
    nomor_hp
  FROM base
  WHERE nomor_hp IS NOT NULL AND nomor_hp != ''
  GROUP BY nomor_hp
  HAVING COUNT(*) > 1
)

SELECT
  COUNT(*) AS total_rows,
  COUNT(DISTINCT customer_id) AS unique_customers,
  COUNT(DISTINCT nomor_hp) AS unique_phone_numbers,

  (SELECT COUNT(*) FROM duplicate_customer) AS duplicated_customer_id,
  (SELECT COUNT(*) FROM duplicate_phone) AS duplicated_phone_number,

  COUNTIF(customer_id IS NULL OR customer_id = '') AS missing_customer_id,
  COUNTIF(nama_customer IS NULL OR nama_customer = '') AS missing_customer_name,
  COUNTIF(nomor_hp IS NULL OR nomor_hp = '') AS missing_phone,

  COUNTIF(
    nomor_hp IS NOT NULL
    AND nomor_hp != ''
    AND NOT REGEXP_CONTAINS(nomor_hp, r'^08[0-9]{8,12}$')
  ) AS invalid_phone_format,

  COUNTIF(first_transaction IS NULL) AS invalid_first_transaction,
  COUNTIF(last_transaction IS NULL) AS invalid_last_transaction,

  COUNTIF(last_transaction < first_transaction) AS invalid_date_sequence,

  COUNTIF(total_order IS NULL OR total_order <= 0) AS invalid_total_order,
  COUNTIF(total_spend IS NULL OR total_spend < 0) AS invalid_total_spend,

  COUNTIF(total_qty_pembelian < qty_pembelian_terakhir) AS invalid_quantity,

  COUNTIF(total_spend < nilai_transaksi_terakhir) AS invalid_transaction_value,

  COUNTIF(
    aov_source IS NOT NULL
    AND ABS(aov_source - SAFE_DIVIDE(total_spend, total_order)) > 1
  ) AS aov_mismatch

FROM base;
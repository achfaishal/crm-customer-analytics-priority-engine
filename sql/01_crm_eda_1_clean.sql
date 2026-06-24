CREATE OR REPLACE VIEW
  `ksb-project-499802.crm_analysis.crm_cleaned` AS

WITH raw AS (
  SELECT
    CAST(`Customer ID` AS STRING) AS customer_id,
    TRIM(CAST(`Nama Customer` AS STRING)) AS nama_customer,

    REGEXP_REPLACE(
      CAST(`Nomor HP` AS STRING),
      r'[^0-9]',
      ''
    ) AS phone_digits,

    TRIM(CAST(Alamat AS STRING)) AS alamat,
    INITCAP(TRIM(CAST(Kota AS STRING))) AS kota,
    INITCAP(TRIM(CAST(Provinsi AS STRING))) AS provinsi,

    TRIM(CAST(`First Transaction` AS STRING)) AS first_transaction_raw,
    TRIM(CAST(`Last Transaction` AS STRING)) AS last_transaction_raw,

    TRIM(CAST(`Produk Transaksi Terakhir` AS STRING)) AS produk_terakhir,

    SAFE_CAST(`Total Order` AS INT64) AS total_order,
    SAFE_CAST(`Qty Pembelian Terakhir` AS INT64) AS qty_pembelian_terakhir,
    SAFE_CAST(`Total Qty Pembelian` AS INT64) AS total_qty_pembelian,

    SAFE_CAST(
      REGEXP_REPLACE(CAST(`Nilai Transaksi Terakhir` AS STRING), r'[^0-9.-]', '')
      AS NUMERIC
    ) AS nilai_transaksi_terakhir,

    SAFE_CAST(
      REGEXP_REPLACE(CAST(`Total Spend` AS STRING), r'[^0-9.-]', '')
      AS NUMERIC
    ) AS total_spend,

    SAFE_CAST(
      REGEXP_REPLACE(CAST(AOV AS STRING), r'[^0-9.-]', '')
      AS NUMERIC
    ) AS aov_source,

    TRIM(CAST(`CS Owner` AS STRING)) AS cs_owner,
    TRIM(CAST(`Metode Pembayaran` AS STRING)) AS metode_pembayaran,
    TRIM(CAST(`Notes CRM` AS STRING)) AS notes_crm

  FROM
    `ksb-project-499802.crm_analysis.CRM_Raw_Data`
)

SELECT
  customer_id,
  nama_customer,

  CASE
    WHEN STARTS_WITH(phone_digits, '62')
      THEN CONCAT('0', SUBSTR(phone_digits, 3))

    WHEN STARTS_WITH(phone_digits, '8')
      THEN CONCAT('0', phone_digits)

    ELSE phone_digits
  END AS nomor_hp,

  alamat,
  kota,
  provinsi,

  SAFE.PARSE_DATE('%e %b %Y', first_transaction_raw) AS first_transaction,
  SAFE.PARSE_DATE('%e %b %Y', last_transaction_raw) AS last_transaction,

  produk_terakhir,
  total_order,
  qty_pembelian_terakhir,
  total_qty_pembelian,
  nilai_transaksi_terakhir,
  total_spend,
  aov_source,
  cs_owner,
  metode_pembayaran,
  notes_crm

FROM raw;
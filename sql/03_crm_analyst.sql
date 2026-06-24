CREATE OR REPLACE VIEW
  `ksb-project-499802.crm_analysis.crm_customer_analysis` AS

WITH base AS (
  SELECT
    *,

    CASE
      WHEN customer_id IS NULL OR customer_id = ''
        THEN 'Missing Customer ID'

      WHEN first_transaction IS NULL OR last_transaction IS NULL
        THEN 'Missing Transaction Date'

      WHEN last_transaction < first_transaction
        THEN 'Invalid Transaction Sequence'

      WHEN total_order IS NULL OR total_order <= 0
        THEN 'Invalid Total Order'

      WHEN total_spend IS NULL OR total_spend < 0
        THEN 'Invalid Total Spend'

      ELSE 'Valid'
    END AS data_status

  FROM
    `ksb-project-499802.crm_analysis.crm_cleaned`
),

metrics AS (
  SELECT
    *,

    DATE_ADD(
      MAX(last_transaction) OVER (),
      INTERVAL 1 DAY
    ) AS ref_date,

    DATE_DIFF(
      DATE_ADD(MAX(last_transaction) OVER (), INTERVAL 1 DAY),
      last_transaction,
      DAY
    ) AS recency_days,

    DATE_DIFF(last_transaction, first_transaction, DAY) AS purchase_span_days,

    DATE_DIFF(
      DATE_ADD(MAX(last_transaction) OVER (), INTERVAL 1 DAY),
      first_transaction,
      DAY
    ) AS customer_age_days,

    SAFE_DIVIDE(
      DATE_DIFF(last_transaction, first_transaction, DAY),
      NULLIF(total_order - 1, 0)
    ) AS avg_purchase_interval_days,

    SAFE_DIVIDE(total_spend, NULLIF(total_order, 0)) AS aov_calculated

  FROM base
),

scored AS (
  SELECT
    *,

    CASE
      WHEN data_status != 'Valid' THEN NULL
      ELSE 6 - NTILE(5) OVER (ORDER BY recency_days ASC)
    END AS r_score,

    CASE
      WHEN data_status != 'Valid' THEN NULL
      ELSE NTILE(5) OVER (ORDER BY total_order ASC)
    END AS f_score,

    CASE
      WHEN data_status != 'Valid' THEN NULL
      ELSE NTILE(5) OVER (ORDER BY total_spend ASC)
    END AS m_score,

    SAFE_DIVIDE(
      recency_days,
      NULLIF(avg_purchase_interval_days, 0)
    ) AS overdue_ratio,

    CASE
      WHEN avg_purchase_interval_days > 0
        THEN DATE_ADD(
          last_transaction,
          INTERVAL CAST(ROUND(avg_purchase_interval_days) AS INT64) DAY
        )
      ELSE NULL
    END AS estimated_reorder_date,

    CASE
      WHEN REGEXP_CONTAINS(
        LOWER(COALESCE(notes_crm, '')),
        r'(reminder|ingatkan|stok|habis|repeat|beli lagi)'
      )
        THEN 'Reorder Intent'

      WHEN REGEXP_CONTAINS(
        LOWER(COALESCE(notes_crm, '')),
        r'(promo|paket|bundle|bundling|diskon|hemat)'
      )
        THEN 'Promo or Bundle Intent'

      WHEN REGEXP_CONTAINS(
        LOWER(COALESCE(notes_crm, '')),
        r'(edukasi|cara|konsultasi|rekomendasi|tanya|informasi|aturan)'
      )
        THEN 'Education Intent'

      WHEN REGEXP_CONTAINS(
        LOWER(COALESCE(notes_crm, '')),
        r'(keluarga|orang tua|ibu|ayah|anak)'
      )
        THEN 'Family Usage'

      ELSE 'General'
    END AS crm_intent,

    REGEXP_CONTAINS(
      LOWER(COALESCE(produk_terakhir, '')),
      r'(paket|bundle|bundling)'
    ) AS is_bundle_product

  FROM metrics
),

segmented AS (
  SELECT
    *,

    CONCAT(
      CAST(r_score AS STRING),
      CAST(f_score AS STRING),
      CAST(m_score AS STRING)
    ) AS rfm_score,

    r_score + f_score + m_score AS rfm_total_score,

    CASE
      WHEN recency_days <= 30 THEN '0-30 Days'
      WHEN recency_days <= 60 THEN '31-60 Days'
      WHEN recency_days <= 90 THEN '61-90 Days'
      ELSE '>90 Days'
    END AS recency_band,

    CASE
      WHEN data_status != 'Valid'
        THEN 'Data Issue'

      WHEN r_score >= 4 AND f_score >= 4 AND m_score >= 4
        THEN 'Champions'

      WHEN r_score >= 3 AND f_score >= 4
        THEN 'Loyal Customers'

      WHEN r_score >= 4 AND f_score <= 2
        THEN 'Promising Customers'

      WHEN r_score <= 2 AND m_score >= 4
        THEN 'High Value at Risk'

      WHEN r_score <= 2 AND f_score >= 3
        THEN 'At Risk'

      WHEN r_score = 1 AND f_score <= 2
        THEN 'Hibernating'

      WHEN r_score >= 3 AND f_score BETWEEN 2 AND 3
        THEN 'Potential Loyalists'

      ELSE 'Needs Attention'
    END AS rfm_segment,

    CASE
      WHEN data_status != 'Valid'
        THEN 'Data Issue'

      WHEN avg_purchase_interval_days IS NULL
        OR avg_purchase_interval_days <= 0
        THEN
          CASE
            WHEN recency_days > 90 THEN 'High Risk'
            WHEN recency_days > 60 THEN 'Medium Risk'
            WHEN recency_days > 30 THEN 'Low Risk'
            ELSE 'Active'
          END

      WHEN overdue_ratio >= 2 THEN 'Critical Risk'
      WHEN overdue_ratio >= 1.5 THEN 'High Risk'
      WHEN overdue_ratio >= 1 THEN 'Medium Risk'
      WHEN overdue_ratio >= 0.75 THEN 'Low Risk'
      ELSE 'Active'
    END AS churn_risk,

    CASE
      WHEN m_score = 5 THEN 'Very High Value'
      WHEN m_score = 4 THEN 'High Value'
      WHEN m_score = 3 THEN 'Medium Value'
      ELSE 'Low Value'
    END AS customer_value_tier

  FROM scored
),

prioritized AS (
  SELECT
    *,

    CASE
      WHEN data_status != 'Valid'
        THEN 0

      WHEN m_score >= 4
        AND churn_risk IN ('Critical Risk', 'High Risk')
        THEN 1

      WHEN crm_intent = 'Reorder Intent'
        AND churn_risk IN ('Critical Risk', 'High Risk', 'Medium Risk')
        THEN 1

      WHEN churn_risk IN ('Critical Risk', 'High Risk')
        THEN 2

      WHEN crm_intent = 'Promo or Bundle Intent'
        AND is_bundle_product = FALSE
        AND recency_days <= 60
        THEN 2

      WHEN churn_risk IN ('Medium Risk', 'Low Risk')
        THEN 3

      ELSE 4
    END AS priority_rank

  FROM segmented
)

SELECT
  *,

  CASE priority_rank
    WHEN 0 THEN 'P0 - Data Review'
    WHEN 1 THEN
      CASE
        WHEN m_score >= 4
          THEN 'P1 - High Value Win-back'
        ELSE 'P1 - Reorder Follow-up'
      END
    WHEN 2 THEN
      CASE
        WHEN churn_risk IN ('Critical Risk', 'High Risk')
          THEN 'P2 - Win-back'
        ELSE 'P2 - Upsell Opportunity'
      END
    WHEN 3 THEN 'P3 - Retention Nurture'
    ELSE 'P4 - Maintain'
  END AS crm_priority,

  CASE
    WHEN priority_rank = 0
      THEN 'Validasi data sebelum customer dihubungi'

    WHEN priority_rank = 1 AND m_score >= 4
      THEN 'Hubungi secara personal dan tawarkan program win-back'

    WHEN priority_rank = 1
      THEN 'Hubungi untuk reminder stok dan repeat order'

    WHEN priority_rank = 2
      AND churn_risk IN ('Critical Risk', 'High Risk')
      THEN 'Kirim campaign reaktivasi berdasarkan produk terakhir'

    WHEN priority_rank = 2
      THEN 'Tawarkan paket atau bundling yang relevan'

    WHEN priority_rank = 3
      THEN 'Kirim edukasi, reminder ringan, atau promo reguler'

    ELSE 'Pertahankan komunikasi rutin'
  END AS recommended_action,

  ROUND(aov_calculated, 0) AS potential_next_order_value

FROM prioritized;
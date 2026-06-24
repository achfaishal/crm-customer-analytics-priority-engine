# Metric Definitions

## Reference Date

The analysis reference date is calculated from the latest transaction date in the dataset plus one day. This makes the analysis reproducible and prevents the output from changing automatically every day.

## Recency Days

Number of days between the customer's last transaction date and the analysis reference date.

## Frequency

Total number of orders made by the customer.

## Monetary Value

Total historical spend of the customer.

## RFM Score

RFM score is calculated using three behavioral dimensions:

- R Score: based on recency.
- F Score: based on total order.
- M Score: based on total spend.

The score is used to classify customers into business segments such as Champions, Loyal Customers, High Value at Risk, At Risk, and others.

## Overdue Ratio

Overdue ratio compares how long a customer has been inactive against their normal purchase interval.

Formula:

```text
overdue_ratio = recency_days / avg_purchase_interval_days
```

This allows churn risk to be calculated based on each customer's own purchase behavior, not only based on fixed recency thresholds.

## Churn Risk

Customer churn risk is classified into Active, Low Risk, Medium Risk, High Risk, and Critical Risk.

## High Value at Risk

Customers with low recency score but high monetary score.

These customers are important because they have high historical value but are showing inactivity signals.

## CRM Priority

CRM priority converts analytical findings into actionable follow-up levels.

Priority levels include:

- P1 - High Value Win-back
- P1 - Reorder Follow-up
- P2 - Win-back
- P2 - Upsell Opportunity
- P3 - Retention Nurture
- P4 - Maintain

## Potential Next-Order Value

Estimated next-order opportunity based on the customer's historical calculated AOV.

This is not a machine learning prediction and should not be interpreted as guaranteed future revenue.

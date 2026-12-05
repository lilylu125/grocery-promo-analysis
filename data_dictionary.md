# Data dictionary

Filled in during Phase 2 (`sql/01_explore.sql`). One table per source table: column · type · meaning · example value · notes.

## Row counts (Phase 1)

| Table | Expected | Actual | Status |
|---|---|---|---|
| causal | 36,786,524 | 36,786,524 | OK |
| coupons | 124,548 | 124,548 | OK |
| campaign_table | 7,208 | 7,208 | OK |
| demographics | 801 | 801 | OK |
| transactions | ~2.6M | 2,595,732 | OK |
| products | 92,353 | 92,353 | OK |
| campaign_desc | 30 | 30 | OK |
| coupon_redempt | 2,318 | 2,318 | OK |

Households in transactions: 2,500 · Week range: 1–102 (102 weeks) · Demographics coverage: 801 of 2,500 households (32.0%)

Loaded 2026-12-05 with DuckDB 1.5.6. All 8 counts match.

## transactions (transaction_data.csv)

| Column | Type | Meaning | Example | Notes |
|---|---|---|---|---|
| household_key | | | | join key |
| BASKET_ID | | | | |
| DAY | | | | |
| PRODUCT_ID | | | | join key |
| QUANTITY | | | | |
| SALES_VALUE | | | | |
| STORE_ID | | | | join key |
| RETAIL_DISC | | | | check sign before Q1b |
| TRANS_TIME | VARCHAR | | | loaded as text to keep HHMM leading zeros |
| WEEK_NO | | | | join key |
| COUPON_DISC | | | | |
| COUPON_MATCH_DISC | | | | |

## causal (causal_data.csv)

| Column | Type | Meaning | Example | Notes |
|---|---|---|---|---|
| PRODUCT_ID | | | | |
| STORE_ID | | | | |
| WEEK_NO | | | | |
| display | VARCHAR | | | '0' = not on display |
| mailer | VARCHAR | | | '0' = not in mailer |

<!-- Add products, demographics, campaign_table, campaign_desc, coupons, coupon_redempt in Phase 2 -->

## Cleaning rules
1. [e.g. exclude rows with SALES_VALUE <= 0 or QUANTITY <= 0: N rows]
2. [e.g. exclude departments KIOSK-GAS, ...: N rows]

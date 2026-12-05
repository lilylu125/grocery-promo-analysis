-- 00_check_counts.sql
-- Compares each table's row count against the expected count (Phase 1 check table).
-- Run after 00_load.sql:  .read sql/00_check_counts.sql   Every row should say OK.
--
-- Expected-count sources:
--   causal 36,786,524 / coupons 124,548 / campaign_table 7,208 / demographics 801
--     -> from the sprint plan (Baselight mirror of the Kaggle files).
--   transactions 2,595,732 / products 92,353 / campaign_desc 30 / coupon_redempt 2,318
--     -> counted from the Kaggle files on 2026-12-05 (first load).

WITH expected(table_name, expected_rows, source) AS (
    VALUES
        ('causal',         36786524, 'plan'),
        ('coupons',          124548, 'plan'),
        ('campaign_table',     7208, 'plan'),
        ('demographics',        801, 'plan'),
        ('transactions',    2595732, 'counted'),
        ('products',          92353, 'counted'),
        ('campaign_desc',        30, 'counted'),
        ('coupon_redempt',     2318, 'counted')
),
actual AS (
    SELECT 'causal'         AS table_name, COUNT(*) AS actual_rows FROM causal         UNION ALL
    SELECT 'coupons',                      COUNT(*)                FROM coupons        UNION ALL
    SELECT 'campaign_table',               COUNT(*)                FROM campaign_table UNION ALL
    SELECT 'demographics',                 COUNT(*)                FROM demographics   UNION ALL
    SELECT 'transactions',                 COUNT(*)                FROM transactions   UNION ALL
    SELECT 'products',                     COUNT(*)                FROM products       UNION ALL
    SELECT 'campaign_desc',                COUNT(*)                FROM campaign_desc  UNION ALL
    SELECT 'coupon_redempt',               COUNT(*)                FROM coupon_redempt
)
SELECT e.table_name,
       e.expected_rows,
       a.actual_rows,
       a.actual_rows - e.expected_rows AS diff,
       e.source,
       CASE WHEN a.actual_rows = e.expected_rows       THEN 'OK'
            WHEN ABS(a.actual_rows - e.expected_rows) <= 5 THEN 'CLOSE (a few rows off)'
            ELSE 'RELOAD (rerun this table in 00_load.sql)' END AS status
FROM expected e
JOIN actual a USING (table_name)
ORDER BY e.expected_rows DESC;

-- Column-type check for the two columns Q1/Q1b depend on: both must say VARCHAR.
SELECT column_name, data_type
FROM information_schema.columns
WHERE table_name = 'causal' AND column_name IN ('display', 'mailer');

-- Values for the resume bullet and README (Phase 1, step 4): copy these into data_dictionary.md.
SELECT COUNT(*)                       AS transaction_rows,
       COUNT(DISTINCT household_key)  AS households,
       MIN(WEEK_NO)                   AS first_week,
       MAX(WEEK_NO)                   AS last_week
FROM transactions;

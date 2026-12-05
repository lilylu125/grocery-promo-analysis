-- 00_load.sql
-- Loads the 8 dunnhumby "The Complete Journey" CSVs into grocery.duckdb (Phase 1).
-- Run from the repo root:  duckdb grocery.duckdb  then  .read sql/00_load.sql
--
-- Changes from the plan's version (read_csv_auto with no options):
--   1. causal_data: display and mailer are forced to VARCHAR. They hold codes such as
--      '0','1'...'9','A' (display) and '0','A','D','F','H'... (mailer). If DuckDB's type
--      sniffer only samples numeric rows it guesses BIGINT and the load fails on the first
--      letter, and the Q1/Q1b filter  display <> '0'  needs text anyway.
--   2. transaction_data: TRANS_TIME is forced to VARCHAR so times such as 0015 keep their
--      leading zeros (HHMM format). Cast it later if you need a number.
--   3. Every other column keeps DuckDB's auto-detected type (all IDs and keys come in as
--      BIGINT, money as DOUBLE, descriptions as VARCHAR).
-- GUESS: column names are as published on the Kaggle page (frtgnn/dunnhumby-the-complete-journey).
-- If DuckDB reports "column not found" for display, mailer or TRANS_TIME, run
--   DESCRIBE SELECT * FROM read_csv_auto('data/raw/causal_data.csv');
-- and fix the name in the types = {...} list.

.timer on

CREATE OR REPLACE TABLE transactions AS
SELECT * FROM read_csv_auto('data/raw/transaction_data.csv',
                            types = {'TRANS_TIME': 'VARCHAR'});

CREATE OR REPLACE TABLE products AS
SELECT * FROM read_csv_auto('data/raw/product.csv');

CREATE OR REPLACE TABLE demographics AS
SELECT * FROM read_csv_auto('data/raw/hh_demographic.csv');

-- Largest file (~36.8M rows); expect about 1 minute.
CREATE OR REPLACE TABLE causal AS
SELECT * FROM read_csv_auto('data/raw/causal_data.csv',
                            types = {'display': 'VARCHAR', 'mailer': 'VARCHAR'});

CREATE OR REPLACE TABLE campaign_table AS
SELECT * FROM read_csv_auto('data/raw/campaign_table.csv');

CREATE OR REPLACE TABLE campaign_desc AS
SELECT * FROM read_csv_auto('data/raw/campaign_desc.csv');

CREATE OR REPLACE TABLE coupons AS
SELECT * FROM read_csv_auto('data/raw/coupon.csv');

CREATE OR REPLACE TABLE coupon_redempt AS
SELECT * FROM read_csv_auto('data/raw/coupon_redempt.csv');

.timer off

-- Quick confirmation: should list exactly 8 tables.
SELECT table_name FROM information_schema.tables
WHERE table_schema = 'main' ORDER BY table_name;

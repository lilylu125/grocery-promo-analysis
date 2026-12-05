# Grocery Promotion Analysis: [one-line answer with its number, filled in Session 7]

> Example shape (replace with your result): "In-store displays lift weekly sales of [commodity] by [X]%, [Y]x the lift of [commodity]."

## Business problem
A grocer has a fixed number of display slots, mailer pages and coupon dollars each week. This project measures which product categories and household segments return the most sales per promotion, so that budget goes where it moves sales.

## Data
- **Source:** dunnhumby, *The Complete Journey* ([Kaggle](https://www.kaggle.com/datasets/frtgnn/dunnhumby-the-complete-journey)). Raw files are not in this repo; see *How to reproduce*.
- **Scope:** 2,500 households, weeks 1–102 (102 weeks, about 2 years), one retailer.
- **Row counts** (from `sql/00_check_counts.sql`):

| Table | Source file | Rows |
|---|---|---|
| transactions | transaction_data.csv | 2,595,732 |
| causal | causal_data.csv | 36,786,524 |
| products | product.csv | 92,353 |
| demographics | hh_demographic.csv | 801 |
| campaign_table | campaign_table.csv | 7,208 |
| campaign_desc | campaign_desc.csv | 30 |
| coupons | coupon.csv | 124,548 |
| coupon_redempt | coupon_redempt.csv | 2,318 |

- **Prior work:** Earlier public work on this dataset covers churn prediction, coupon-redemption classification and general sales dashboards; this project measures display, mailer and discount lift by category with the causal_data table.

## Method
- **Q1, promotion lift by category** (`sql/q1_promo_lift.sql`): [3] tables joined; lift = promoted-week sales ÷ non-promoted-week sales per product, median by commodity.
- **Q1b, feature vs discount** (`sql/q1b_promo_depth.sql`): [fill in]
- **Q2, coupon redemption by segment** (`sql/q2_coupons.sql`): [fill in]
- **Q3, top 20% of households** (`sql/q3_top_households.sql`): [fill in]

## Findings
1. [Finding with number]
2. [Finding with number]
3. [Finding with number]

![Page 1: Promotion Lift by Category](dashboard/page1_lift.png)
![Page 2: Customer Segments & Coupons](dashboard/page2_segments.png)

## Recommendations
1. [Tied to finding 1, with estimated $ or % impact]
2. [Tied to finding 2]
3. [Tied to finding 3]

## Limitations
- One retailer, 2 years of data collected years ago.
- Demographics cover 801 of 2,500 households (32.0%); Q2 runs on that subset only.
- Promotions often run in the same week as a price cut; Q1b separates the two, Q1 does not.
- Weeks with zero sales are missing from the data, which understates lift.
- Q2 spend gaps are associations: households that already spend more may be the ones who redeem.

## How to reproduce
1. Install the [DuckDB CLI](https://duckdb.org/docs/installation/).
2. Download the Kaggle zip and unzip the 8 CSVs into `data/raw/`.
3. From the repo root:
   ```
   duckdb grocery.duckdb
   .read sql/00_load.sql
   .read sql/00_check_counts.sql
   .read sql/02_clean.sql
   .read sql/q1_promo_lift.sql
   ```
   then the other `q` files. Each one writes its output to `results/`.

## Repo layout
```
grocery-promo-analysis/
├── data/raw/            # 8 Kaggle CSVs (git-ignored, never committed)
├── sql/                 # 00_load, 00_check_counts, 01_explore, 02_clean, q1, q1b, q2, q3
├── results/             # CSV output of each query
├── dashboard/           # .pbix or Tableau Public link + page PNGs
├── memo/                # memo.pdf
├── data_dictionary.md
└── README.md
```

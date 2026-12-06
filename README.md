# Starbucks India Retail Sales — Exploratory Data Analysis (SQL & Python)

An end-to-end Exploratory Data Analysis (EDA) project examining Starbucks retail sales, store performance, promotions, and customer experience across India using **SQL** and **Python (pandas, NumPy, Matplotlib, Seaborn)**.

---

## Project Overview

This repository brings together SQL database setup and analytical queries alongside a Python exploratory notebook built on `Starbucks_Retail_Sales_Performance_India_1Sheet_EDA.xlsx` (500 transactions across 37 columns, covering 5 locations/states, 28 store areas, and 12 months in 2025)[cite: 1, 2].

### Key Highlights from the Dataset & Analysis
* **Dataset Scale:** 500 records, 37 features, 18,500 total cells, with **0 missing values** and **0 duplicate rows / duplicate `Transaction_ID` entries**.
* **Geographic & Format Coverage:** Spans **Mumbai** (143 transactions), **Delhi** (118), **Chennai** (111), **Kerala** (72), and **Goa** (56) across 28 retail store areas and 5 store formats (led by *Mall Flagship* with 180 records and *Powai* with 31).
* **Customer Demographics & Retention:** Most frequent age group is **25–34 (Millennial)** (189), most common income bracket is **₹10–₹20 LPA** (155), most common visit cadence is **2–3 times a week** (144), and **401 out of 500** respondents indicate `"Yes"` for `Will_Continue_Buying`.
* **Financial & Experience Metrics (Sample Summary):**
  * **Mean Net Sales:** ₹777.07 (min ₹180.00, max ₹4,400.00)
  * **Mean Gross Margin %:** ~68.18% (min 52.00%, max 75.51%)
  * **Mean Overall CSAT (1–5):** 3.904
  * **Median / Mean NPS (0–10):** Median `8.0`, Mean `7.52` (range `4` to `10`)

---

## Repository Structure

```text
├── SQL_project sales (EDA).sql   # Schema creation, table management, and analytical SQL queries
├── starbucks_eda.ipynb           # Python EDA notebook (data inspection, missing/duplicate checks, correlations, plots)
└── README.md                     # Project documentation


**Schema & SQL Queries (SQL_project sales (EDA).sql)**

The SQL script sets up database and table structures (starbucks_str, starbucks_india_eda, and the starbucks_retail_sales_eda / starbucks_retail_sales schema with 37 columns) and covers:

** Store Area Ranking:**
Ranks Retail_Store_Area by total Net_Sales_INR within each City_State using RANK() OVER (PARTITION BY ... ORDER BY ... DESC).Category Revenue Share: Computes each Retail_Category's Net_Sales_INR and percentage share of overall net sales using window functions.

**Promotions vs. Margin & Satisfaction:**
 Uses a CTE (promo_summary) to compare order counts, average discount %, net sales, gross profit, gross margin %, CSAT, and NPS across Promo_Used.

**Experience Drivers & Retention:**
 Aggregates average ratings (Rating_Product_Quality_1_5, Rating_Checkout_Speed_1_5, Rating_Price_Value_1_5, Rating_Store_Merchandising_1_5, Overall_CSAT_1_5) and NPS_Score_0_10 grouped by Will_Continue_Buying.

**Monthly Cumulative Revenue:**
 Tracks monthly net sales and running cumulative net sales across Month.Filtered Multi-Clause Aggregation: Filters Weekday transactions with Net_Sales_INR >= 300, grouping by city and category with HAVING thresholds on order count and CSAT.

**Target Joins & Set Operations:**
Includes INNER JOIN and LEFT JOIN patterns against city_sales_targets to evaluate target variance/status, plus UNION ALL to combine top net-sales and top-discount transactions.


**Python EDA Workflow (starbucks_eda.ipynb)**

**Setup & Data Loading:**
 Imports pandas, numpy, matplotlib.pyplot, and seaborn, and loads /content/Starbucks_Retail_Sales_Performance_India_1Sheet_EDA.xlsx.

** Structural Inspection:**
Reviews head(), tail(), sample(6), shape (500, 37), columns, dtypes, info(), describe(), and describe(include="all").

**Data Quality Checks:**
 Verifies zero null values (via counts, percentages, and a missing-value heatmap) and confirms zero duplicate rows or duplicate Transaction_ID values.

**Statistical & Correlation Analysis:**
Computes central tendency and range metrics (Overall_CSAT_1_5, NPS_Score_0_10, Age_Group), city distribution (City_State.value_counts()), and numeric feature correlations (df.corr(numeric_only=True)).

**Visualizations:**
 Generates a 5-bin histogram overview for Rating_Product_Quality_1_5, Rating_Checkout_Speed_1_5, and Overall_CSAT_1_5.

**Getting Started
Prerequisites**

Python 3.x with pandas, numpy, matplotlib, seaborn, and openpyxl (for .xlsx reading).
SQL Database (e.g., MySQL) to execute the DDL and analytical queries.   

**Data Preparation & Modeling (Power Query + DAX)

Power Query Transformations**

Loaded and validated the Excel sales dataset, checking data types, column naming consistency, and missing/duplicate records.

Prepared clean dimension and metric fields for time-based slicing, regional comparisons, and category breakdowns.

Built a dedicated Date / Calendar structure to support reliable time-intelligence calculations and trend visuals.

**Key DAX Measures**

Total Transactions: Counts total retail transactions across active filter selections.

Net Sales & Gross Margin %: Aggregates net revenue and calculates gross margin percentage to monitor profitability alongside top-line sales.

Promo Usage %: Measures the share of transactions utilizing promotions to assess promotional adoption and margin trade-offs.

Continue Buying %: Tracks the proportion of customers indicating continued buying intent (Will_Continue_Buying) to gauge loyalty and retention health.

Trend & Forecast Metrics: Supports rolling trend comparisons and growth-adjusted sales projections over time.

**Dashboard Design, Slicers & Visuals**

Interactive Slicers: Dynamic filtering by Month, Quarter, City/State (Mumbai, Delhi, Chennai, Kerala, Goa), Store Format, and Retail Category.

KPI Cards: High-level summary cards for core financial, promotional, retention, and satisfaction metrics.

Comparative & Breakdown Charts: Visuals comparing sales, margins, promotional impact, and CSAT/NPS across cities, store areas, customer segments, and categories.

Forecasting & Outlier Highlights: Time-series trend and forecasting visuals paired with conditional formatting to highlight top/bottom performers and anomalies.


****Running the Project****

**Clone the repository and place**

Starbucks_Retail_Sales_Performance_India_1Sheet_EDA.xlsx in your working directory (or update the file path in the notebook).
Open and run the cells in the Jupyter/Colab notebook to reproduce the EDA outputs and charts.

Run SQL_project sales (EDA).
sql in your SQL client after loading the dataset into your target table.
   
Clone or download the repository files (Starbucks_Sales_EDA.pbix and Starbucks_Retail_Sales_Performance_India_1Sheet_EDA.xlsx).
Open Starbucks_Sales_EDA.pbix in Power BI Desktop.
If prompted, update the Excel data source path in Power Query Editor (Transform Data → Data source settings) to point to your local copy of Starbucks_Retail_Sales_Performance_India_1Sheet_EDA.xlsx, then click Close & Apply.
Use the slicers and cross-filtering visuals to explore regional, category, promotional, and retention patterns.


##  Author

- Name: Madeshwaran
- Username: madeshwaran6723
- GitHub link: (https://github.com/madeshwaran6723/Project)

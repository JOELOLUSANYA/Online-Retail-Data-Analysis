# Online-Retail-Data-Analysis
End-to-end SQL Data  Cleaning, EDA and business performance analysis on e-commerce transactional data.
## 📌 Project Overview
This project presents an end-to-end data analysis workflow performed on an e-commerce transactional dataset containing **541,909 raw transaction records**. Using **SQL**, the dataset was systematically cleaned, validated, and queried to evaluate global sales performance, customer purchasing frequency, revenue distribution by country, and seasonal trends.

---

## Task 1: Dataset Understanding

* **Dataset Source:** Online Retail e-commerce transactional dataset.
* **Total Raw Record Count:** **541,909 records**
* **Primary Key / Line Item Identifiers:** `InvoiceNo` (Transaction ID) paired with `StockCode` (Product SKU)
* **Schema & Data Types:**
  * `InvoiceNo` (NVARCHAR) — Unique transaction identifier; prefixed with 'C' for cancelled orders.
  * `StockCode` (NVARCHAR) — Product SKU identifier.
  * `Description` (NVARCHAR) — Product title/name.
  * `Quantity` (INT) — Units purchased per transaction line.
  * `InvoiceDate` (DATETIME) — Order timestamp.
  * `UnitPrice` (FLOAT) — Unit price per product in GBP (£).
  * `CustomerID` (FLOAT/INT) — Unique client identification number.
  * `Country` (NVARCHAR) — Country of customer residence.

---

## Task 2: Data Cleaning Process

Data quality screening revealed missing customer identifiers, duplicate records, cancelled orders, and invalid prices. A structured SQL cleaning pipeline was implemented to create a clean staging dataset (`online_retail_clean`):

1. **Missing Values:**
   * **`CustomerID`:** Identified **135,080 missing values**. Nulls were excluded during customer-level behavioral and RFM segmentation queries.
   * **`Description`:** Identified **1,454 missing values**. Imputed with `'Unknown'` or filtered out non-inventory lines.
2. **Duplicate Records:**
   * Applied a CTE using `ROW_NUMBER() OVER(PARTITION BY InvoiceNo, StockCode, Quantity, InvoiceDate ORDER BY InvoiceDate)` to detect and delete **5,268 exact duplicate rows**.
3. *Data Validation & Filtering:**
   * Filtered out returns and cancellations (`Quantity > 0` and `InvoiceNo NOT LIKE 'C%'`).
   * Filtered out zero or negative unit prices (`UnitPrice > 0`).
   * Created a calculated field: `TotalSales = Quantity * UnitPrice`.

### 📊 Data Cleaning Summary

 Issue Identified | Cleaning Action Taken | Records Impacted |

| **Missing Customer IDs* | Filtered out nulls for customer queries | 135,080 rows |
| **Missing Descriptions** | Imputed missing values with `'Unknown'` | 1,454 rows |
| **Duplicate Transactions** | Removed exact duplicates via `ROW_NUMBER()` | 5,268 rows |
| **Returns / Cancellations** | Filtered to `Quantity > 0` and `InvoiceNo NOT LIKE 'C%'` | ~10,624 rows |
| **Zero/Negative Unit Prices** | Filtered to `UnitPrice > 0` | 2,515 rows |


## Task 3: Exploratory Data Analysis (EDA)

### 1. Summary Statistics (Numerical Features)

| Metric | Quantity | Unit Price (£) | Line Total Sales (£) |
| :--- | :--- | :--- | :--- |
| **Minimum** | 1 | £0.001 | £0.001 |
| **Maximum** | 80,995 | £13,541.33 | £168,469.60 |
| **Average (Mean)** | ~10.65 units | £3.12 | £20.86 |
| **Standard Deviation** | 156.24 | £35.04 | £270.83 |


### 2. Transaction Baseline & Order Frequency Distribution

* **Total Cleaned Unique Invoices:** **18,536**
* **Unique Active Customers:** **4,339**
* **Customer Distribution by Order Volume:**
  * **1–2 Orders:** 2,933 customers (67.6% of customer base)
  * **3–5 Orders:** 820 customers (18.9%)
  * **6–10 Orders:** 363 customers (8.4%)
  * **11+ Orders:** 223 high-frequency VIP buyers (5.1%)

---

## Task 4: Key Business Insights

1. **Geographic Sales Concentration:**
   * The **United Kingdom** accounts for **£8,187,806.37** (over **84%** of total platform sales volume). 
   * Top international markets include the **Netherlands** (£284,661.54), **EIRE** (£263,276.82), and **Germany** (£221,698.21).
2. **Top-Performing Products:**
   * **`PAPER CRAFT , LITTLE BIRDIE`** generated the highest single order sales total (£168,469.60), followed by **`REGENCY CAKESTAND 3 TIER`** (£164,762.19) and **`WHITE HANGING HEART T-LIGHT HOLDER`** (£99,668.49).
3. **Q4 Seasonality Spike:**
   * Sales volume accelerates into Q4, rising from September (£1,019,687.62) and October (£1,070,704.67) to a peak in **November (£1,461,756.25)** due to holiday purchasing.
4. **VIP Wholesale Value:**
   * Top wholesale clients drive disproportionate revenue: **CustomerID 14646** generated **£280,206.02** across 74 orders, and **CustomerID 18102** generated **£259,657.30** across 43 orders.

## 📄 Executive Summary

1. PROJECT OVERVIEW
   Analyzed 541,909 raw e-commerce order logs using SQL to evaluate revenue 
   drivers, geographic sales concentration, seasonal trends, and customer 
   purchasing frequency.

2. DATA CLEANING HIGHLIGHTS
   - Total Raw Records Processed : 541,909
   - Duplicate Lines Deleted      : 5,268
   - Missing Customer IDs Handled  : 135,080
   - Returns/Cancelled Orders     : Filtered (Quantity > 0 AND UnitPrice > 0)
   - Cleaned Order Baseline       : 18,536 Unique Invoices across 4,339 Customers

3. KEY METRICS SUMMARY
   - Total Net Revenue          : ~£9.74 Million
   - Average Item Unit Price    : £3.12
   - Peak Sales Volume Month    : November (£1.46 Million)
   - Core Geographic Market     : United Kingdom (84%+ Total Gross Revenue)

4. ACTIONABLE RECOMMENDATIONS
   - Domestic Retention: Focus loyalty campaigns on UK customers, who generate 
     over £8.18M of overall platform volume.
   - VIP Accounts Program: Create a key account tier for the 223 clients 
     ordering 11+ times, as top accounts generate over £250k each.
   - Q4 Inventory Ramp-up: Increase stock of top decor/gift items (Regency 
     Cakestand, T-Light Holders) prior to September to prepare for peak  November demad.

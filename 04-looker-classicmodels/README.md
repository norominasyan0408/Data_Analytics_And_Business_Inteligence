# 📈 ClassicModels Interactive Sales & Performance Dashboard (Looker Studio)

![Looker Studio](https://img.shields.io/badge/Looker_Studio-4285F4?style=for-the-badge&logo=google&logoColor=white)
![Data Blending](https://img.shields.io/badge/Data_Modeling-Blended_Sources_&_Calculated_Fields-34A853?style=for-the-badge)

[![Open Live Dashboard](https://img.shields.io/badge/🚀_Open_Live_Interactive_Dashboard-4285F4?style=for-the-badge&logo=google-analytics&logoColor=white)](https://datastudio.google.com/s/nF_hIwF45mQ)

## 📌 Project Overview
An interactive cloud-based Business Intelligence dashboard built in **Google Looker Studio** on the **ClassicModels** dataset. Designed for quick executive access, cross-filtering, and tracking revenue, order volume, product line performance, and regional sales distribution.

---

## 🖼️ Dashboard Preview

### 1. Executive Overview & KPI Scorecard
![Looker Studio Overview](images/01_looker_overview.png)

### 2. Product Line & Regional Breakdown
![Looker Studio Details](images/02_looker_details.png)

---

## 🛠️ Key Technical Implementations

* **Data Preparation & Blending:**
  * Connected relational tables (`orders`, `orderdetails`, `products`, `customers`, `offices`) using **Extracted Data Sources** for fast dashboard responsiveness and **Data Blending** across keys.
* **Custom Calculated Fields:**
  * Built report-level and data-source-level calculated metrics for `Total Revenue` (`quantityOrdered * priceEach`), `Average Order Value (AOV)`, `Profit Margin %`, and `Order Fulfillment Rate`.
* **Interactive Controls & UX:**
  * **Date Range Control** for dynamic period comparisons (YoY / MoM).
  * **Drop-down & Fixed-size List Filters** for `Product Line`, `Country`, `Office City`, and `Order Status`.
  * **Cross-Filtering Charts** enabling one-click drill-down across scorecards, geo maps, and time-series line charts.

---

## 💡 Key Analytical Takeaways
1. **Seasonal Revenue Peaks:** Time-series tracking highlights strong Q4 sales surges driven by holiday retail restocking.
2. **Geographic Concentration:** North America (USA) and Western Europe (France, Spain) account for the highest order volume and revenue share.
3. **Product Line Leadership:** *Classic Cars* and *Vintage Cars* consistently outperform other categories in both unit volume and gross margin.
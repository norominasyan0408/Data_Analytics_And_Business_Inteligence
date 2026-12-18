# 🚨 Crime Incidents & Law Enforcement Analytics (Power BI)

![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![DAX](https://img.shields.io/badge/DAX-Time_&_Geo_Intelligence-0078D4?style=for-the-badge)
![Power Query](https://img.shields.io/badge/Power_Query-Data_Transformation-107C41?style=for-the-badge)

## 📌 Project Overview
An end-to-end interactive Business Intelligence solution analyzing public safety records, crime incident trends, spatial hotspots, and police operational efficiency. Designed to support law enforcement leadership in optimizing patrol allocation and improving case resolution rates.

---

## 🖼️ Dashboard Pages & Visual Walkthrough

### 1. Executive Crime Overview
High-level KPI tracking of total reported incidents, temporal trends, crime severity distributions, and peak reporting periods.
![Executive Crime Overview](images/01_executive_crime_overview.png)

### 2. Geospatial & Hotspots
Interactive geographic mapping isolating high-density crime clusters, district-level breakdowns, and location-specific incident patterns.
![Geospatial & Hotspots](images/02_geospatial_hotspots.png)

### 3. Operations, Officers & Case Resolution
Operational deep-dive evaluating arrest rates, case clearance/resolution status, response times, and officer/unit workload distribution.
![Operations, Officers & Case Resolution](images/03_operations_case_resolution.png)

---

## 🗄️ Data Modeling & Architecture
The raw crime dataset was cleaned in Power Query and structured into an analytical model connecting incident records with geographic, temporal, and operational tables.


---

## 🛠️ Key Technical Implementations

* **Power Query (ETL):**
  * Cleaned missing coordinates, standardized offense descriptions, and parsed timestamps into separate Date and Hour attributes.
  * Grouped granular incident codes into high-level crime categories for clear executive reporting.
* **DAX Measures:**
  * **Core Metrics:** `Total Incidents`, `Cleared Cases`, `Case Clearance Rate %`, `Arrest Rate %`, `Avg Response Time`.
  * **Trend & Comparative Metrics:** `MoM / YoY Incident Change %`, `Hotspot Concentration %`.
* **Interactive UX & Storytelling:**
  * **Page Navigation & Bookmarks** for seamless transitions between Executive, Geospatial, and Operational views.
  * **Dynamic Slicers & Cross-Filtering** by Year, District, Crime Category, and Case Status.

---

## 📐 Sample DAX Formulas

```dax
// Total Reported Incidents
Total Incidents = COUNTROWS(CrimeIncidents)

// Case Clearance (Resolution) Rate %
Clearance Rate % = 
DIVIDE(
    CALCULATE([Total Incidents], CrimeIncidents[CaseStatus] = "Cleared" || CrimeIncidents[CaseStatus] = "Closed"),
    [Total Incidents],
    0
)

// Arrest Rate %
Arrest Rate % = 
DIVIDE(
    CALCULATE([Total Incidents], CrimeIncidents[ArrestMade] = TRUE()),
    [Total Incidents],
    0
)

💡 Key Analytical Takeaways
Temporal & Spatial Clustering: Incidents concentrate heavily during specific evening windows and within top high-density districts, enabling targeted patrol deployment.

Case Resolution Bottlenecks: Separating violent vs. property offenses reveals distinct clearance rate gaps across districts and operational units.

Resource Optimization: Aligning officer dispatch shifts with peak incident hours directly supports faster response times and higher resolution rates.

🚀 How to Use This Project
Download the .pbix file from this folder (or clone the repository).

Open it in Microsoft Power BI Desktop.

Use the navigation panel and slicers to filter by district, crime type, or timeframe.
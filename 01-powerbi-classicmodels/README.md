# 📊 ClassicModels Sales, Credit Risk & Logistics Dashboard (Power BI)

![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![DAX](https://img.shields.io/badge/DAX-Advanced_Measures-0078D4?style=for-the-badge)
![Power Query](https://img.shields.io/badge/Power_Query-ETL_&_Data_Modeling-107C41?style=for-the-badge)

## 📌 Project Overview
An end-to-end Business Intelligence solution built on the **ClassicModels** relational database (a global scale-model vehicle distributor). This multi-page executive report evaluates revenue growth, customer credit exposure, and supply chain/logistics efficiency to support data-driven management decisions.

---

## 🖼️ Dashboard Pages & Visual Walkthrough

### 1. Sales Performance
Executive tracking of total revenue, gross profit margins, order volume trends, and sales performance across offices and sales representatives.
![Sales Performance](images/01_sales_performance.png)

### 2. Customer and Credit Risk
Analysis of customer segmentation, geographic revenue concentration, payment behavior, and credit limit utilization to identify high-risk accounts.
![Customer and Credit Risk](images/02_customer_credit_risk.png)

### 3. Product and Logistics
Deep-dive into product line profitability, inventory turnover, order fulfillment statuses (`Shipped`, `On Hold`, `Disputed`), and shipping lead times.
![Product and Logistics](images/03_product_logistics.png)

---

## 🗄️ Data Modeling & Architecture (Star Schema)
The raw relational tables (`orders`, `orderdetails`, `products`, `customers`, `employees`, `offices`, `payments`) were cleaned in Power Query and structured into a **Star Schema** for optimal DAX calculation performance.

* **Fact Tables:** `OrderDetails` (quantities, unit prices, sales amounts), `Payments` (customer payment transactions)
* **Dimension Tables:** `Orders`, `Products`, `Customers`, `Employees`, `Offices`, and a dedicated **`Date Table`** for Time Intelligence.

![Data Model](images/04_data_model.png)

---

## 🛠️ Key Technical Implementations

* **Power Query (ETL):**
  * Cleaned missing values in `state` and `comments` fields and standardized data types.
  * Calculated order fulfillment and shipping lead times (`ShippedDate - OrderDate`) to evaluate logistics performance.
* **DAX Measures & Business Logic:**
  * **Sales KPIs:** `Total Revenue`, `Total Cost`, `Gross Profit`, `Profit Margin %`, `Total Orders`.
  * **Credit & Risk Metrics:** `Total Payments Received`, `Outstanding Balance`, `Credit Limit Utilization %`.
  * **Logistics Metrics:** `Average Shipping Days`, `On-Time Delivery Rate %`, `Backorder / Hold Rate`.
* **Interactive UX:**
  * **Page Navigation & Bookmarks** for seamless switching between Sales, Credit Risk, and Logistics views.
  * **Dynamic Slicers & Cross-Filtering** by Year, Quarter, Product Line, Country, and Order Status.

---

## 📐 Sample DAX Formulas

```dax
// Total Revenue
Total Revenue = 
SUMX(
    OrderDetails, 
    OrderDetails[quantityOrdered] * OrderDetails[priceEach]
)

// Gross Profit & Margin %
Gross Profit = [Total Revenue] - [Total Cost]

Profit Margin % = 
DIVIDE([Gross Profit], [Total Revenue], 0)

// Customer Credit Utilization %
Credit Utilization % = 
DIVIDE([Outstanding Balance], SUM(Customers[creditLimit]), 0)

// Average Shipping Lead Time (Days)
Avg Shipping Days = 
AVERAGEX(
    FILTER(Orders, NOT(ISBLANK(Orders[shippedDate]))),
    DATEDIFF(Orders[orderDate], Orders[shippedDate], DAY)
)

💡 Key Business Insights & Recommendations
Sales & Margin Optimization: Classic Cars and Vintage Cars drive the largest share of revenue and gross profit, warranting priority inventory allocation.

Proactive Credit Risk Control: Tracking Outstanding Balance against Credit Limit isolates B2B accounts nearing credit saturation before new orders are approved.

Logistics Bottleneck Resolution: Monitoring shipping lead times alongside On Hold and Disputed orders helps pinpoint regional fulfillment delays.

🚀 How to Use This Project
Download the .pbix file from this repository (or clone the repo).

Open it in Microsoft Power BI Desktop.

Use the navigation panel and slicers to explore Sales, Credit Risk, and Logistics metrics across different timeframes and regions.
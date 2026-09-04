# 🍔 McDonald's Sales Forecasting & Demand Prediction Analysis

<p align="center">

**End-to-End Data Analytics | Sales Analysis | Demand Analysis | Forecasting | Power BI**

</p>

---

## 📌 Project Overview

This project is an end-to-end **Data Analytics and Sales Forecasting project** developed to analyze historical sales performance, identify demand patterns, understand seasonality, and generate business recommendations for better demand planning.

The project was developed using a **synthetic McDonald's-style sales dataset** containing 15,000 cleaned sales records covering the period from **2023 to 2025**.

The analysis follows a complete data analytics workflow:

**Raw Data → Data Cleaning → SQL Analysis → Trend Analysis → Demand Analysis → Forecasting → Power BI Dashboard → Business Insights**

> ⚠️ **Important:** The dataset used in this project is synthetic and was created for educational and portfolio purposes. It is **not official McDonald's corporate data**.

---

# 🎯 Project Objective

The main objective of this project is to understand how historical sales data can be used to identify trends, analyze customer demand, forecast future sales, and support business decision-making.

The project focuses on business challenges such as:

- Sudden increases or decreases in product demand
- Poor sales planning
- Inefficient inventory management
- Seasonal fluctuations in demand
- Identifying products with strong future demand
- Improving demand and inventory planning

The project requirements included historical sales analysis, seasonal analysis, basic trend-based forecasting, an interactive dashboard, and business recommendations. fileciteturn3file0L26-L45

---

# 🧩 Business Problem

A retail/food-service business needs to understand:

- Which periods generate the highest sales?
- Which products contribute the most revenue?
- Which products have the highest demand?
- Are there recurring seasonal patterns?
- Which cities and stores perform better?
- How do promotions and order types affect sales?
- What could future sales look like based on historical trends?
- How can inventory and staffing be planned more effectively?

This project uses historical sales data to answer these questions through SQL analysis and Power BI visualization.

---

# 📊 Dataset Overview

## Dataset Coverage

| Attribute | Details |
|---|---|
| Dataset Type | Synthetic McDonald's-style sales data |
| Original Records | 15,025 |
| Final Cleaned Records | 15,000 |
| Duplicate Records Removed | 25 |
| Time Period | 2023–2025 |
| Cities | 10 |
| Stores | 50 |
| Products | 15 |

The project instructions required a relevant sales dataset with a minimum of 10,000 rows. fileciteturn3file0L35-L51

---

## 📅 Time Period

The dataset covers:

**January 2023 – December 2025**

This provides three years of historical sales data for:

- Daily analysis
- Weekly analysis
- Monthly analysis
- Yearly analysis
- Seasonal analysis
- Year-over-year growth analysis
- Trend-based forecasting

The SQL analysis includes yearly and monthly sales trends as well as weekly and daily analysis. fileciteturn3file6L859-L885 fileciteturn3file4L498-L536

---

# 🗂️ Dataset Columns

The dataset contains information about orders, products, locations, sales, customers, promotions, and time.

### Order Information

- `Order_ID`
- `Order_Date`
- `Store_ID`

### Location Information

- `City`

### Product Information

- `Product`
- `Category`

### Sales Information

- `Quantity`
- `Unit_Price`
- `Discount`
- `Total_Sales`

### Customer & Order Information

- `Payment_Method`
- `Customer_Type`
- `Order_Type`

### Business Context

- `Promotion`
- `Weather`

### Time Features

- `Year`
- `Month_Number`
- `Month`
- `Week_Number`
- `Day_of_Week`

---

# 🧹 Data Cleaning & Preprocessing

The raw dataset intentionally contained several data-quality issues to simulate a realistic data-cleaning workflow.

### Data cleaning steps performed

- Removed duplicate records
- Standardized text values
- Normalized inconsistent order-type values
- Handled missing categorical values
- Converted dates to the appropriate date format
- Converted numerical columns to appropriate data types
- Removed invalid records
- Validated quantity, price, and sales values
- Recalculated `Total_Sales`
- Created time-based analytical columns
- Sorted the final dataset
- Validated the final cleaned dataset

### Cleaning Result

**Raw dataset:** 15,025 records

**Duplicates removed:** 25

**Final cleaned dataset:** 15,000 records

---

# 🛠️ Tools & Technologies

| Technology | Purpose |
|---|---|
| Microsoft Excel | Data inspection, preprocessing and validation |
| SQL Server | Data storage and analytical querying |
| SQL Server Management Studio (SSMS) | SQL development and analysis |
| Power BI | Interactive dashboard and visualization |
| DAX | Power BI calculations and measures |
| GitHub | Version control, documentation and portfolio |

---

# 🔎 Data Analysis Performed

The SQL analysis was designed around the main business requirements of the project.

## 1. Data Validation

Validated:

- Number of records
- Date range
- Data structure
- Sample records

---

## 2. Key Business KPIs

Calculated:

- Total Sales
- Total Units Sold
- Total Orders
- Average Order Value

---

## 3. Yearly Sales Analysis

Analyzed yearly:

- Total Sales
- Units Sold
- Number of Orders
- Year-over-Year Growth

---

## 4. Monthly Sales Analysis

Analyzed:

- Monthly revenue
- Monthly units sold
- Monthly sales movement
- Highest-performing months

---

## 5. Weekly Sales Analysis

Analyzed sales performance by:

- Year
- Week Number
- Total Sales
- Units Sold

---

## 6. Daily & Peak Sales Analysis

Identified the highest-performing sales days based on:

- Daily Sales
- Units Sold
- Number of Orders

The SQL analysis specifically ranks the top daily sales periods. fileciteturn3file4L525-L536

---

## 7. Product Performance

Analyzed each product using:

- Total Sales
- Units Sold
- Average Order Sales
- Product ranking

---

## 8. Category Performance

Compared product categories based on:

- Total Sales
- Units Sold

---

## 9. City Performance

Analyzed each city using:

- Orders
- Units Sold
- Total Sales

---

## 10. Store Performance

Analyzed individual stores using:

- Orders
- Units Sold
- Total Sales

---

## 11. Day-of-Week Analysis

Compared sales performance across days of the week to identify stronger demand periods.

---

## 12. Promotion Analysis

Compared promotional and non-promotional sales using:

- Orders
- Units Sold
- Total Sales
- Average Order Sales

---

## 13. Order Type Analysis

Analyzed sales by order type to understand different ordering patterns.

---

## 14. Payment Method Analysis

Compared sales and orders across payment methods.

---

## 15. Customer Type Analysis

Analyzed customer segments using:

- Orders
- Units Sold
- Total Sales
- Average Order Value

---

## 16. Weather vs Sales

Analyzed sales performance under different weather conditions.

---

# 📈 Seasonality Analysis

Seasonal patterns were analyzed by calculating average monthly sales across multiple years.

This approach helps identify recurring high- and low-demand periods.

The SQL analysis calculates average monthly sales across the available years to identify seasonal patterns. fileciteturn3file1L142-L162

---

# 📊 Year-over-Year Growth

Year-over-year sales growth was calculated using SQL to compare yearly performance.

The analysis uses the previous year's sales as the comparison period and calculates the percentage change. fileciteturn3file5L644-L672

### Latest YoY Sales Growth

**1.65%**

This indicates a positive year-over-year movement in the latest analyzed year.

---

# 🏆 Key Business Results

## 💰 Total Sales

**₹6,964,387**

---

## 🧾 Total Orders

**15,000**

---

## 📦 Total Units Sold

**50,539**

---

## 💵 Average Order Value

**₹464.29**

---

## 📅 Highest Individual Sales Month

**December 2025**

Sales:

**₹218,862**

---

## 🍔 Top Product by Sales

**Big Mac**

Total Sales:

**₹1,018,689**

---

## 🥇 Top Category by Sales

**Burgers**

Total Sales:

**₹3,822,217**

---

# 📦 Demand Analysis

Product demand was evaluated using total quantity sold.

The SQL analysis ranks products based on total units sold and also calculates average quantity per order. fileciteturn3file5L675-L704

### Strong Recent Demand Products

Based on the recent demand analysis, the strongest demand candidates were:

| Rank | Product |
|---:|---|
| 1 | French Fries |
| 2 | McAloo Tikki |
| 3 | Big Mac |
| 4 | Chicken McNuggets |
| 5 | Coke |

Recent demand growth was evaluated by comparing units sold in the most recent three-month period with the previous three-month period. fileciteturn3file3L334-L388

These products can therefore be considered important candidates when planning future inventory and procurement.

---

# 🔮 Sales Forecasting

A **basic trend-based forecasting approach** was implemented using historical monthly sales.

The SQL forecasting process:

1. Aggregates sales by month
2. Creates a chronological time index
3. Calculates linear trend coefficients
4. Determines the trend slope and intercept
5. Projects sales into future periods
6. Produces a **6-month sales forecast**

The forecasting SQL uses a simple linear trend to estimate the following six months. fileciteturn3file3L391-L488

> **Note:** This is a basic analytical forecast based on historical trend. It is not intended to represent a production-grade machine-learning forecasting model.

---

# 📊 Power BI Dashboard

The project includes a **3-page Power BI dashboard** designed to present the analysis in a clear and business-friendly format.

The dashboard covers the required areas including Total Sales KPI, monthly sales trend, product/category performance, peak sales periods and forecasted sales trend. fileciteturn3file0L58-L64

---

# 📄 Dashboard Page 1 — Sales Overview

The first dashboard page provides a high-level view of overall sales performance.

### Key Components

- Total Sales KPI
- Total Orders KPI
- Total Units Sold KPI
- Average Order Value KPI
- Monthly Sales Trend
- Sales by Category
- Sales by City
- Top Products
- Day-of-Week Performance
- Seasonal Sales Pattern
- Business Snapshot

### Dashboard Preview

![Sales Overview](Sales%20Overview.png)

---

# 📄 Dashboard Page 2 — Product & Demand Analysis

The second page focuses on product performance and demand behavior.

### Key Components

- Product Sales Performance
- Product Quantity / Units Sold
- Category Performance
- Demand Analysis
- Order Type Analysis
- Promotion Analysis
- City Performance
- Demand Insights

### Dashboard Preview

![Product & Demand Analysis](Product%20%26%20Demand%20Analysis.png)

---

# 📄 Dashboard Page 3 — Forecast & Insights

The third page focuses on future sales expectations and business decision-making.

### Key Components

- Historical Sales Trend
- Forecasted Sales Trend
- 6-Month Sales Forecast
- Product Demand Ranking
- Year-over-Year Growth
- Forecasted Category Comparison
- Key Insights
- Business Recommendations

### Dashboard Preview

![Forecast & Insights](Forecast%20%26%20Insights.png)

---

# 💡 Business Insights

The analysis provides several actionable business insights.

### 1. High-value products should receive greater planning attention

Products with consistently high sales and strong recent demand can be prioritized for inventory planning.

### 2. Seasonal patterns can support preparation

Historical monthly sales patterns can help the business prepare inventory and operational capacity before expected high-demand periods.

### 3. Sales trends can support workforce planning

Day-of-week and weekly sales patterns can help optimize staffing during higher-demand periods.

### 4. Product-level demand analysis can reduce inventory risk

Understanding which products are gaining or maintaining demand can help reduce both stockouts and excess inventory.

### 5. Forecasting can support forward planning

Trend-based forecasts can provide an initial estimate of future sales and help management prepare procurement and operational plans.

---

# 📌 Business Recommendations

## 1. Improve Inventory Planning

Use historical sales and recent product demand to maintain appropriate inventory levels for high-demand products.

---

## 2. Prepare for Peak Periods

Increase inventory and operational capacity before historically strong sales periods.

---

## 3. Prioritize High-Demand Products

Use recent demand trends to identify products that require greater inventory attention.

---

## 4. Optimize Staff Scheduling

Use daily, weekly and day-of-week sales patterns to allocate staff according to expected demand.

---

## 5. Use Forecasting for Procurement

Use historical sales trends and forecasted demand to support purchasing and procurement decisions.

---

## 6. Monitor Product Demand Regularly

Compare recent demand with previous periods to identify products experiencing increases or decreases in demand.

---

## 7. Combine Multiple Business Signals

For stronger demand planning, combine:

**Historical Sales + Seasonality + Product Demand + Promotions + Forecasting**

rather than relying on a single metric.

---

# ❓ Business Questions & Answers

## 1. Which months have the highest sales?

The analysis identifies high-performing months by aggregating sales across monthly periods.

The highest individual month in the dataset was:

**December 2025 — ₹218,862**

---

## 2. Is there a seasonal pattern in sales?

Yes.

Monthly sales were analyzed across multiple years to identify recurring variations and seasonal demand patterns.

---

## 3. What is the overall sales trend?

The project analyzes yearly and monthly sales movement and calculates year-over-year growth.

The latest YoY growth identified in the analysis is:

**1.65%**

---

## 4. Which products are expected to have high demand in the future?

Recent demand analysis identified the following products as strong demand candidates:

- French Fries
- McAloo Tikki
- Big Mac
- Chicken McNuggets
- Coke

These products should receive attention during future inventory and demand planning.

---

## 5. How can the company improve demand planning?

The company can improve demand planning by combining:

- Historical sales
- Seasonal patterns
- Product demand
- Recent demand growth
- Promotional activity
- Day-of-week patterns
- Sales forecasts

This can support better inventory, staffing, procurement and operational planning.

---

# 🔄 End-to-End Project Workflow

```text
                 RAW DATA
                    │
                    ▼
          DATA CLEANING & PREPROCESSING
                    │
                    ▼
              SQL SERVER / SSMS
                    │
                    ▼
           EXPLORATORY DATA ANALYSIS
                    │
        ┌───────────┼────────────┐
        ▼           ▼            ▼
      SALES      PRODUCT      SEASONAL
      TRENDS     DEMAND       PATTERNS
        │           │            │
        └───────────┼────────────┘
                    ▼
             SALES FORECASTING
                    │
                    ▼
              POWER BI DASHBOARD
                    │
                    ▼
          BUSINESS INSIGHTS
                    │
                    ▼
          RECOMMENDATIONS

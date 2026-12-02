# McDonald's-Style Sales Forecasting & Demand Analysis

How much revenue might the next six months bring if the historical sales trend continues? I analyzed **15,000 synthetic orders** from 50 stores across 10 cities between January 2023 and December 2025. This portfolio study uses simulated McDonald's-style transactions.

![Sales overview with monthly revenue, top products, and category performance](Sales%20Overview.png)

## Sales and product demand

| Question | Finding in the simulated data |
| --- | --- |
| How much did customers spend? | ₹6,964,387 across 15,000 orders, averaging ₹464.29 per order. |
| When did monthly sales peak? | December 2025 recorded ₹218,862. Sales for the full year grew 1.65% over 2024. |
| Which products drove revenue? | Burgers generated ₹3,822,217. Big Mac led individual products at ₹1,018,689. |
| Which products warranted a closer look for replenishment? | French Fries ranked first in the recent demand analysis, which compares units sold in the latest three months with the preceding three. |

## Forecast method

I removed 25 duplicate rows from 15,025 raw records and aggregated the cleaned sales by month. The SQL analysis fits a straight line to the 36 monthly totals and extends it through **January–June 2026**. Each projected value estimates sales if the historical trend continues. The model uses month number as its predictor, so seasonal peaks and promotional effects need separate consideration when planning stock or staffing.

## Explore the project

- **Power BI dashboard** · [Sales overview](Sales%20Overview.png) · [Product and demand analysis](Product%20%26%20Demand%20Analysis.png) · [Forecast and insights](Forecast%20%26%20Insights.png)
- **Data and queries** · [Raw workbook](McDonalds_Raw_Sales_Dataset_15000.xlsx) · [Cleaned transactions](McDonalds_Cleaned_Sales_Dataset.csv) · [SQL analysis and forecast](McDonalds_Sales_Analysis.sql)
- **Findings and recommendations** · [Final analysis report](McDonalds_Sales_Forecasting_Final_Analysis_Report.docx)

USE McDonalds_Sales;
GO

/* =========================================================
   McDonald's Sales Forecasting & Demand Analysis
   SQL Server / SSMS
   Dataset: 15,000 records
   ========================================================= */


/* =========================================================
   1. DATA VALIDATION
   ========================================================= */

-- Total number of records
SELECT COUNT(*) AS Total_Rows
FROM dbo.Sales;


-- Check date range
SELECT
    MIN(Order_Date) AS First_Order_Date,
    MAX(Order_Date) AS Last_Order_Date
FROM dbo.Sales;


-- Preview data
SELECT TOP 10 *
FROM dbo.Sales;


/* =========================================================
   2. KEY BUSINESS KPIs
   ========================================================= */

SELECT
    SUM(Total_Sales) AS Total_Sales,
    SUM(Quantity) AS Total_Units_Sold,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    ROUND(
        SUM(Total_Sales) / NULLIF(COUNT(DISTINCT Order_ID), 0),
        2
    ) AS Average_Order_Value
FROM dbo.Sales;


/* =========================================================
   3. YEARLY SALES TREND
   ========================================================= */

SELECT
    Year,
    ROUND(SUM(Total_Sales), 2) AS Total_Sales,
    SUM(Quantity) AS Units_Sold,
    COUNT(DISTINCT Order_ID) AS Orders
FROM dbo.Sales
GROUP BY Year
ORDER BY Year;


/* =========================================================
   4. MONTHLY SALES TREND
   ========================================================= */

SELECT
    Year,
    Month_Number,
    Month,
    ROUND(SUM(Total_Sales), 2) AS Total_Sales,
    SUM(Quantity) AS Units_Sold
FROM dbo.Sales
GROUP BY Year, Month_Number, Month
ORDER BY Year, Month_Number;


/* =========================================================
   5. HIGHEST-SELLING MONTHS
   ========================================================= */

SELECT
    Month_Number,
    Month,
    ROUND(SUM(Total_Sales), 2) AS Total_Sales,
    SUM(Quantity) AS Units_Sold
FROM dbo.Sales
GROUP BY Month_Number, Month
ORDER BY Total_Sales DESC;


/* =========================================================
   6. PRODUCT PERFORMANCE
   ========================================================= */

SELECT
    Product,
    Category,
    SUM(Quantity) AS Units_Sold,
    ROUND(SUM(Total_Sales), 2) AS Total_Sales,
    ROUND(AVG(Total_Sales), 2) AS Average_Order_Sales
FROM dbo.Sales
GROUP BY Product, Category
ORDER BY Total_Sales DESC;


/* =========================================================
   7. CATEGORY PERFORMANCE
   ========================================================= */

SELECT
    Category,
    SUM(Quantity) AS Units_Sold,
    ROUND(SUM(Total_Sales), 2) AS Total_Sales
FROM dbo.Sales
GROUP BY Category
ORDER BY Total_Sales DESC;


/* =========================================================
   8. CITY PERFORMANCE
   ========================================================= */

SELECT
    City,
    COUNT(DISTINCT Order_ID) AS Orders,
    SUM(Quantity) AS Units_Sold,
    ROUND(SUM(Total_Sales), 2) AS Total_Sales
FROM dbo.Sales
GROUP BY City
ORDER BY Total_Sales DESC;


/* =========================================================
   9. STORE PERFORMANCE
   ========================================================= */

SELECT
    Store_ID,
    City,
    COUNT(DISTINCT Order_ID) AS Orders,
    SUM(Quantity) AS Units_Sold,
    ROUND(SUM(Total_Sales), 2) AS Total_Sales
FROM dbo.Sales
GROUP BY Store_ID, City
ORDER BY Total_Sales DESC;


/* =========================================================
   10. DAY-OF-WEEK ANALYSIS
   ========================================================= */

SELECT
    Day_of_Week,
    SUM(Quantity) AS Units_Sold,
    ROUND(SUM(Total_Sales), 2) AS Total_Sales,
    COUNT(DISTINCT Order_ID) AS Orders
FROM dbo.Sales
GROUP BY Day_of_Week
ORDER BY Total_Sales DESC;


/* =========================================================
   11. WEEKLY SALES TREND
   ========================================================= */

SELECT
    Year,
    Week_Number,
    ROUND(SUM(Total_Sales), 2) AS Total_Sales,
    SUM(Quantity) AS Units_Sold
FROM dbo.Sales
GROUP BY Year, Week_Number
ORDER BY Year, Week_Number;


/* =========================================================
   12. PEAK SALES DAYS
   ========================================================= */

SELECT TOP 10
    Order_Date,
    ROUND(SUM(Total_Sales), 2) AS Daily_Sales,
    SUM(Quantity) AS Units_Sold,
    COUNT(DISTINCT Order_ID) AS Orders
FROM dbo.Sales
GROUP BY Order_Date
ORDER BY Daily_Sales DESC;


/* =========================================================
   13. PROMOTION ANALYSIS
   ========================================================= */

SELECT
    Promotion,
    COUNT(DISTINCT Order_ID) AS Orders,
    SUM(Quantity) AS Units_Sold,
    ROUND(SUM(Total_Sales), 2) AS Total_Sales,
    ROUND(AVG(Total_Sales), 2) AS Average_Order_Sales
FROM dbo.Sales
GROUP BY Promotion
ORDER BY Total_Sales DESC;


/* =========================================================
   14. ORDER TYPE ANALYSIS
   ========================================================= */

SELECT
    Order_Type,
    COUNT(DISTINCT Order_ID) AS Orders,
    SUM(Quantity) AS Units_Sold,
    ROUND(SUM(Total_Sales), 2) AS Total_Sales
FROM dbo.Sales
GROUP BY Order_Type
ORDER BY Total_Sales DESC;


/* =========================================================
   15. PAYMENT METHOD ANALYSIS
   ========================================================= */

SELECT
    Payment_Method,
    COUNT(DISTINCT Order_ID) AS Orders,
    ROUND(SUM(Total_Sales), 2) AS Total_Sales
FROM dbo.Sales
GROUP BY Payment_Method
ORDER BY Total_Sales DESC;


/* =========================================================
   16. CUSTOMER TYPE ANALYSIS
   ========================================================= */

SELECT
    Customer_Type,
    COUNT(DISTINCT Order_ID) AS Orders,
    SUM(Quantity) AS Units_Sold,
    ROUND(SUM(Total_Sales), 2) AS Total_Sales,
    ROUND(AVG(Total_Sales), 2) AS Average_Order_Value
FROM dbo.Sales
GROUP BY Customer_Type
ORDER BY Total_Sales DESC;


/* =========================================================
   17. WEATHER VS SALES
   ========================================================= */

SELECT
    Weather,
    COUNT(DISTINCT Order_ID) AS Orders,
    SUM(Quantity) AS Units_Sold,
    ROUND(SUM(Total_Sales), 2) AS Total_Sales
FROM dbo.Sales
GROUP BY Weather
ORDER BY Total_Sales DESC;


/* =========================================================
   18. SEASONAL PATTERN
   Average monthly sales across all years
   ========================================================= */

SELECT
    Month_Number,
    Month,
    ROUND(AVG(Monthly_Sales), 2) AS Average_Monthly_Sales
FROM
(
    SELECT
        Year,
        Month_Number,
        Month,
        SUM(Total_Sales) AS Monthly_Sales
    FROM dbo.Sales
    GROUP BY Year, Month_Number, Month
) AS M
GROUP BY Month_Number, Month
ORDER BY Month_Number;


/* =========================================================
   19. YEAR-OVER-YEAR SALES GROWTH
   ========================================================= */

WITH YearlySales AS
(
    SELECT
        Year,
        SUM(Total_Sales) AS Total_Sales
    FROM dbo.Sales
    GROUP BY Year
)

SELECT
    Year,
    ROUND(Total_Sales, 2) AS Total_Sales,
    ROUND(
        (
            Total_Sales -
            LAG(Total_Sales) OVER (ORDER BY Year)
        )
        /
        NULLIF(
            LAG(Total_Sales) OVER (ORDER BY Year),
            0
        ) * 100,
        2
    ) AS YoY_Growth_Percentage
FROM YearlySales
ORDER BY Year;


/* =========================================================
   20. PRODUCT DEMAND RANKING
   ========================================================= */

SELECT
    Product,
    Category,
    SUM(Quantity) AS Total_Quantity,
    ROUND(AVG(Quantity), 2) AS Average_Quantity_Per_Order,
    RANK() OVER (
        ORDER BY SUM(Quantity) DESC
    ) AS Demand_Rank
FROM dbo.Sales
GROUP BY Product, Category
ORDER BY Demand_Rank;


/* =========================================================
   21. PRODUCT MONTHLY DEMAND
   ========================================================= */

SELECT
    Product,
    Year,
    Month_Number,
    Month,
    SUM(Quantity) AS Units_Sold
FROM dbo.Sales
GROUP BY Product, Year, Month_Number, Month
ORDER BY Product, Year, Month_Number;


/* =========================================================
   22. TOP 5 PRODUCTS BY YEAR
   ========================================================= */

WITH ProductYearSales AS
(
    SELECT
        Year,
        Product,
        SUM(Total_Sales) AS Total_Sales
    FROM dbo.Sales
    GROUP BY Year, Product
),

RankedProducts AS
(
    SELECT
        Year,
        Product,
        Total_Sales,
        RANK() OVER (
            PARTITION BY Year
            ORDER BY Total_Sales DESC
        ) AS Product_Rank
    FROM ProductYearSales
)

SELECT
    Year,
    Product,
    ROUND(Total_Sales, 2) AS Total_Sales,
    Product_Rank
FROM RankedProducts
WHERE Product_Rank <= 5
ORDER BY Year, Product_Rank;


/* =========================================================
   23. RECENT PRODUCT DEMAND GROWTH
   ========================================================= */

WITH MaxDate AS
(
    SELECT MAX(Order_Date) AS Max_Order_Date
    FROM dbo.Sales
),

ProductPeriods AS
(
    SELECT
        Product,

        SUM(
            CASE
                WHEN Order_Date >= DATEADD(MONTH, -3, Max_Order_Date)
                THEN Quantity
                ELSE 0
            END
        ) AS Recent_3M_Units,

        SUM(
            CASE
                WHEN Order_Date >= DATEADD(MONTH, -6, Max_Order_Date)
                 AND Order_Date < DATEADD(MONTH, -3, Max_Order_Date)
                THEN Quantity
                ELSE 0
            END
        ) AS Previous_3M_Units

    FROM dbo.Sales
    CROSS JOIN MaxDate
    GROUP BY Product
)

SELECT
    Product,
    Recent_3M_Units,
    Previous_3M_Units,

    ROUND(
        (
            Recent_3M_Units - Previous_3M_Units
        )
        /
        NULLIF(
            CAST(Previous_3M_Units AS DECIMAL(18,2)),
            0
        ) * 100,
        2
    ) AS Demand_Growth_Percentage

FROM ProductPeriods
ORDER BY Demand_Growth_Percentage DESC;


/* =========================================================
   24. TREND-BASED SALES FORECAST
   Forecast next 6 months using a simple linear trend
   ========================================================= */

WITH MonthlySales AS
(
    SELECT
        DATEFROMPARTS(Year, Month_Number, 1) AS Sales_Month,
        SUM(Total_Sales) AS Monthly_Sales
    FROM dbo.Sales
    GROUP BY Year, Month_Number
),

TrendData AS
(
    SELECT
        Sales_Month,
        Monthly_Sales,
        ROW_NUMBER() OVER (
            ORDER BY Sales_Month
        ) AS Time_Index
    FROM MonthlySales
),

Regression AS
(
    SELECT
        COUNT(*) AS N,
        SUM(Time_Index) AS Sum_X,
        SUM(Monthly_Sales) AS Sum_Y,
        SUM(Time_Index * Monthly_Sales) AS Sum_XY,
        SUM(Time_Index * Time_Index) AS Sum_X2
    FROM TrendData
),

Coefficients AS
(
    SELECT
        CAST(
            (N * Sum_XY - Sum_X * Sum_Y)
            /
            NULLIF(
                (N * Sum_X2 - Sum_X * Sum_X),
                0
            )
            AS DECIMAL(18,6)
        ) AS Slope,

        CAST(
            (
                Sum_Y -
                (
                    (N * Sum_XY - Sum_X * Sum_Y)
                    /
                    NULLIF(
                        (N * Sum_X2 - Sum_X * Sum_X),
                        0
                    )
                ) * Sum_X
            )
            /
            NULLIF(N,0)
            AS DECIMAL(18,6)
        ) AS Intercept,

        N AS Last_Index

    FROM Regression
)

SELECT
    DATEADD(
        MONTH,
        V.Month_Ahead,
        (SELECT MAX(Sales_Month) FROM MonthlySales)
    ) AS Forecast_Month,

    ROUND(
        Intercept +
        Slope * (Last_Index + V.Month_Ahead),
        2
    ) AS Forecasted_Sales

FROM Coefficients

CROSS JOIN
(
    VALUES
        (1),
        (2),
        (3),
        (4),
        (5),
        (6)
) AS V(Month_Ahead)

ORDER BY Forecast_Month;


/* =========================================================
   END OF SQL ANALYSIS
   ========================================================= */
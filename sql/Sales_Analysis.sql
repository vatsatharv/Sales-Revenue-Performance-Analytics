USE superstore_analytics;
SHOW TABLES;

/*
PROJECT: Sales & Revenue Performance Analytics

BUSINESS PROBLEM:
The retailer generates significant revenue, but profitability
is uneven across product categories, subcategories, and regions.

OBJECTIVE:
Identify the factors affecting profitability and determine
opportunities to improve overall business performance.

KEY AREAS OF ANALYSIS:
1. Overall Sales and Profitability
2. Category and Subcategory Performance
3. Discount Impact on Profitability
4. Regional Performance
5. Returned Orders
6. Sales and Profit Trends
*/

-- 1. Overall Business Performance
SELECT
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    (SUM(Profit) / NULLIF(SUM(Sales), 0)) * 100 AS Profit_Margin,
    COUNT(DISTINCT `Order ID`) AS Total_Orders
FROM orders;

-- 2. Category Performance
SELECT
    Category,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity,
    (SUM(Profit) / NULLIF(SUM(Sales), 0)) * 100 AS Profit_Margin
FROM orders
GROUP BY Category
ORDER BY Total_Sales DESC;

-- 3. Product Subcategory Analysis
SELECT
    Category,
    `Sub-Category`,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    (SUM(Profit) / NULLIF(SUM(Sales), 0)) * 100 AS Profit_Margin
FROM orders
GROUP BY Category, `Sub-Category`
ORDER BY Total_Profit ASC;

-- 4. Subcategory Profitability Classification
SELECT
    `Sub-Category`,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    CASE
        WHEN SUM(Profit) < 0 THEN 'Loss Making'
        WHEN SUM(Profit) = 0 THEN 'Break Even'
        ELSE 'Profitable'
    END AS Profit_Status
FROM orders
GROUP BY `Sub-Category`
ORDER BY Total_Profit ASC;

-- 5. Discount Impact on Profitability
SELECT
    Discount,
    COUNT(*) AS Transaction_Lines,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND(
        (SUM(Profit) / NULLIF(SUM(Sales), 0)) * 100,
        2
    ) AS Profit_Margin_Percent
FROM orders
GROUP BY Discount
ORDER BY Discount;

-- 6. Regional Performance
SELECT
    o.Region,
    p.`Regional Manager`,
    COUNT(DISTINCT o.`Order ID`) AS Total_Orders,
    ROUND(SUM(o.Sales), 2) AS Total_Sales,
    ROUND(SUM(o.Profit), 2) AS Total_Profit,
    ROUND(
        (SUM(o.Profit) / NULLIF(SUM(o.Sales), 0)) * 100,
        2
    ) AS Profit_Margin_Percent
FROM orders AS o
INNER JOIN people AS p
    ON o.Region = p.Region
GROUP BY
    o.Region,
    p.`Regional Manager`
ORDER BY Total_Profit DESC;

-- 7. Returned Orders Analysis
SELECT
    CASE
        WHEN r.`Order ID` IS NOT NULL THEN 'Returned'
        ELSE 'Not Returned'
    END AS Return_Status,
    COUNT(DISTINCT o.`Order ID`) AS Total_Orders,
    ROUND(SUM(o.Sales), 2) AS Total_Sales,
    ROUND(SUM(o.Profit), 2) AS Total_Profit,
    ROUND(
        (SUM(o.Profit) / NULLIF(SUM(o.Sales), 0)) * 100,
        2
    ) AS Profit_Margin_Percent
FROM orders AS o
LEFT JOIN (
    SELECT DISTINCT `Order ID`
    FROM returns
) AS r
    ON o.`Order ID` = r.`Order ID`
GROUP BY Return_Status;

-- 8. Monthly Sales and Profit Trends
SELECT
    DATE_FORMAT(`Order Date`, '%Y-%m') AS Order_Month,
    COUNT(DISTINCT `Order ID`) AS Total_Orders,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND(
        (SUM(Profit) / NULLIF(SUM(Sales), 0)) * 100,
        2
    ) AS Profit_Margin_Percent
FROM orders
GROUP BY DATE_FORMAT(`Order Date`, '%Y-%m')
ORDER BY Order_Month;

-- TOOLS: MySQL
-- DATASET: Sample Superstore

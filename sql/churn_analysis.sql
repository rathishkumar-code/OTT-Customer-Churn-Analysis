SHOW TABLES;
SHOW DATABASES;
USE ott_churn_db;


/*Start SQL Analysis Query1: Total Customers*/
SELECT COUNT(*) AS Total_Customers
FROM ott_churn_final;

-- Query 2: Churned Customers
SELECT COUNT(*) AS Churned_Customers
FROM ott_churn_final
WHERE Cancelled_Subscription = 'Yes';

-- Query 3: Active Customers
SELECT COUNT(*) AS Active_Customers
FROM ott_churn_final
WHERE Cancelled_Subscription = 'No';

-- Query 4: Overall Churn Rate
SELECT
ROUND(
SUM(
CASE
WHEN Cancelled_Subscription='Yes'
THEN 1
ELSE 0
END
) * 100.0 / COUNT(*),
2
) AS Churn_Rate
FROM ott_churn_final;

-- Query 5: Churn by Subscription Plan
SELECT
Subscription_Plan,
COUNT(*) AS Customers,
SUM(
CASE
WHEN Cancelled_Subscription='Yes'
THEN 1
ELSE 0
END
) AS Churned_Customers
FROM ott_churn_final
GROUP BY Subscription_Plan;

-- Query 6: Revenue by Subscription Plan
SELECT
Subscription_Plan,
ROUND(
SUM(Lifetime_Revenue),
2
) AS Revenue
FROM ott_churn_final
GROUP BY Subscription_Plan;

-- Query 7: Average Subscription Fee
SELECT
ROUND(
AVG(Monthly_Subscription_Fee),
2
) AS Avg_Monthly_Fee
FROM ott_churn_final;

-- Query 8: Average Tenure
SELECT
ROUND(
AVG(Subscription_Tenure),
2
) AS Avg_Tenure
FROM ott_churn_final;

-- Query 9: Top Revenue Customers
SELECT
Customer_ID,
Lifetime_Revenue
FROM ott_churn_final
ORDER BY Lifetime_Revenue DESC
LIMIT 10;

-- Query 10: Churn by Payment Method
SELECT
Payment_Method,
COUNT(*) AS Customers,
SUM(
CASE
WHEN Cancelled_Subscription='Yes'
THEN 1
ELSE 0
END
) AS Churned
FROM ott_churn_final
GROUP BY Payment_Method;

-c



-- Query 13: Churn Rate by Partner Status
SELECT
    Has_Partner,
    COUNT(*) AS Customers,
    ROUND(
        SUM(CASE WHEN Cancelled_Subscription='Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate
FROM ott_churn_final
GROUP BY Has_Partner;

-- Query 14: Churn Rate by Dependents
SELECT
    Has_Dependents,
    COUNT(*) AS Customers,
    ROUND(
        SUM(CASE WHEN Cancelled_Subscription='Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate
FROM ott_churn_final
GROUP BY Has_Dependents;

-- Query 15: Average Revenue by Churn Status
SELECT
    Cancelled_Subscription,
    ROUND(AVG(Lifetime_Revenue),2) AS Avg_Revenue
FROM ott_churn_final
GROUP BY Cancelled_Subscription;

-- Query 16: Average Tenure by Churn Status
SELECT
    Cancelled_Subscription,
    ROUND(AVG(Subscription_Tenure),2) AS Avg_Tenure
FROM ott_churn_final
GROUP BY Cancelled_Subscription;

-- Query 17: High-Value Customers
SELECT
    Customer_ID,
    Lifetime_Revenue
FROM ott_churn_final
ORDER BY Lifetime_Revenue DESC
LIMIT 20;

-- Query 18: Revenue Lost Due to Churn
SELECT
    ROUND(SUM(Lifetime_Revenue),2) AS Revenue_Lost
FROM ott_churn_final
WHERE Cancelled_Subscription='Yes';

-- Query 19: Top Churn Risk Segment
SELECT
    Subscription_Plan,
    Payment_Method,
    COUNT(*) AS Customers,
    SUM(CASE WHEN Cancelled_Subscription='Yes' THEN 1 ELSE 0 END) AS Churned
FROM ott_churn_final
GROUP BY Subscription_Plan, Payment_Method
ORDER BY Churned DESC;

-- Query 20: Monthly Revenue Potential
SELECT
    ROUND(SUM(Monthly_Subscription_Fee),2) AS Monthly_Revenue
FROM ott_churn_final
WHERE Cancelled_Subscription='No';

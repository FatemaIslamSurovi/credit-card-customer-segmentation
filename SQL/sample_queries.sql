-- =============================================================
-- Sample SQL Queries for Data Insights
-- Project: Credit Card Spending & Customer Segmentation
-- Author: Fatema Islam Surovi
-- Description:
-- These queries generate key business insights from the engineered
-- customer data and the K-Means clustering results.
-- =============================================================

USE creditcarddb;

-- =============================================================
-- 1️⃣ Total number of customers
-- =============================================================
SELECT COUNT(*) AS total_customers
FROM customer_features;

-- =============================================================
-- 2️⃣ Average Income and Spending by Education Level
-- =============================================================
SELECT 
    Education,
    ROUND(AVG(Income), 2) AS avg_income,
    ROUND(AVG(TotalSpend), 2) AS avg_spending
FROM customer_features
GROUP BY Education
ORDER BY avg_income DESC;

-- =============================================================
-- 3️⃣ Customers with High Spending but Low Recency (recent buyers)
-- =============================================================
SELECT 
    customer_id,
    Income,
    TotalSpend,
    Recency
FROM customer_features
WHERE TotalSpend > 2000 AND Recency < 30
ORDER BY TotalSpend DESC;

-- =============================================================
-- 4️⃣ Average Spending and Income by Marital Status
-- =============================================================
SELECT 
    Marital_Status,
    ROUND(AVG(Income), 2) AS avg_income,
    ROUND(AVG(TotalSpend), 2) AS avg_spend
FROM customer_features
GROUP BY Marital_Status
ORDER BY avg_spend DESC;

-- =============================================================
-- 5️⃣ Segment Insights (after Python K-Means clustering)
-- =============================================================
-- Shows how different segments behave by spending and income.
SELECT 
    s.Segment,
    COUNT(*) AS num_customers,
    ROUND(AVG(f.Income), 2) AS avg_income,
    ROUND(AVG(f.TotalSpend), 2) AS avg_spend,
    ROUND(AVG(f.Recency), 2) AS avg_recency
FROM customer_features f
JOIN customer_segments s USING(customer_id)
GROUP BY s.Segment
ORDER BY avg_spend DESC;

-- =============================================================
-- 6️⃣ Top 10 High-Value Customers (based on TotalSpend)
-- =============================================================
SELECT 
    customer_id,
    TotalSpend,
    Income,
    Recency
FROM customer_features
ORDER BY TotalSpend DESC
LIMIT 10;

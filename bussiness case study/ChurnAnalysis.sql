-- ChurnAnalysis.sql  (MySQL 8.0)
-- Project: Turning Losses into Loyalty - Churn Risk Analysis
-- Dataset: CustomerSubscriptions.csv (10,000 rows, AI-generated practice data)

-- ===== SETUP =====
CREATE DATABASE IF NOT EXISTS churn_db;
USE churn_db;

DROP TABLE IF EXISTS CustomerSubscriptions;
CREATE TABLE CustomerSubscriptions (
  CustomerID INT PRIMARY KEY,
  Name VARCHAR(100),
  Age INT,
  Gender VARCHAR(10),
  SubscriptionType VARCHAR(20),
  SubscriptionDate DATE,
  LastLoginDate DATE,
  TotalSessions INT,
  FeedbackScore INT,
  IsChurned TINYINT
);

-- Run login as: mysql -u root -p --local-infile=1
LOAD DATA LOCAL INFILE 'D:/bussiness case study/CustomerSubscriptions.csv'
INTO TABLE CustomerSubscriptions
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

SELECT COUNT(*) AS Total_Rows FROM CustomerSubscriptions;  -- expected 10000

-- ===== PART 1: ANALYSIS QUERIES =====

-- Q1. Active vs Churned customers by SubscriptionType
SELECT SubscriptionType,
       SUM(CASE WHEN IsChurned = 0 THEN 1 ELSE 0 END) AS Active_Customers,
       SUM(CASE WHEN IsChurned = 1 THEN 1 ELSE 0 END) AS Churned_Customers
FROM CustomerSubscriptions
GROUP BY SubscriptionType;

-- Q2. Average FeedbackScore by SubscriptionType and Gender
SELECT SubscriptionType, Gender, ROUND(AVG(FeedbackScore),2) AS Avg_Feedback
FROM CustomerSubscriptions
GROUP BY SubscriptionType, Gender
ORDER BY SubscriptionType, Gender;

-- Q3. Customers with < 5 sessions AND feedback < 5
SELECT *
FROM CustomerSubscriptions
WHERE TotalSessions < 5 AND FeedbackScore < 5;

-- Q4. Customers not logged in for past 60 days
SELECT *
FROM CustomerSubscriptions
WHERE LastLoginDate < DATE_SUB(CURDATE(), INTERVAL 60 DAY);

-- Q5. Churn rate by SubscriptionType
SELECT SubscriptionType,
       COUNT(*) AS Total_Customers,
       SUM(IsChurned) AS Churned,
       ROUND(SUM(IsChurned)*100.0/COUNT(*),2) AS Churn_Rate_Percent
FROM CustomerSubscriptions
GROUP BY SubscriptionType;

-- Q6. Top 10 customers with longest subscriptions
SELECT CustomerID, Name, SubscriptionType, SubscriptionDate,
       DATEDIFF(CURDATE(), SubscriptionDate) AS Days_Subscribed
FROM CustomerSubscriptions
ORDER BY SubscriptionDate ASC
LIMIT 10;

-- Q7. Age group-wise churn analysis
SELECT CASE WHEN Age BETWEEN 18 AND 25 THEN '18-25'
            WHEN Age BETWEEN 26 AND 35 THEN '26-35'
            WHEN Age BETWEEN 36 AND 45 THEN '36-45'
            WHEN Age BETWEEN 46 AND 55 THEN '46-55'
            ELSE '56+' END AS Age_Group,
       COUNT(*) AS Total_Customers,
       SUM(IsChurned) AS Churned,
       ROUND(SUM(IsChurned)*100.0/COUNT(*),2) AS Churn_Rate_Percent
FROM CustomerSubscriptions
GROUP BY Age_Group
ORDER BY Age_Group;

-- Dashboard helper table (Power BI / Excel mate)
DROP TABLE IF EXISTS ChurnData;
CREATE TABLE ChurnData AS
SELECT *,
  CASE WHEN Age BETWEEN 18 AND 25 THEN '18-25'
       WHEN Age BETWEEN 26 AND 35 THEN '26-35'
       WHEN Age BETWEEN 36 AND 45 THEN '36-45'
       WHEN Age BETWEEN 46 AND 55 THEN '46-55'
       ELSE '56+' END AS AgeGroup,
  DATEDIFF(CURDATE(), LastLoginDate) AS DaysSinceLastLogin,
  CASE WHEN IsChurned=1 THEN 'Churned' ELSE 'Active' END AS Status
FROM CustomerSubscriptions;

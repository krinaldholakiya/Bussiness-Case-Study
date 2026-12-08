<div align="center">

# -- ! Turning Losses into Loyalty ! --
### *Analyzing Churn Risk in Subscription-Based Services using SQL & Power BI*

[![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![Power BI](https://img.shields.io/badge/Power%20BI-Dashboard-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)](https://powerbi.microsoft.com/)
[![SQL](https://img.shields.io/badge/SQL-Analysis%20Queries-CC2927?style=for-the-badge&logo=databricks&logoColor=white)](https://www.mysql.com/)
[![Data](https://img.shields.io/badge/Dataset-10%2C000%20Customers-4CAF50?style=for-the-badge)](#-dataset-description)

<br/>

> *"Acquiring a customer is expensive. Keeping one is smart. Understand why they leave, and you can make them stay."*

</div>

---

## 📋 Table of Contents

- [📌 Overview](#-overview)
- [🎯 Problem Statement](#-problem-statement)
- [✨ Key Features](#-key-features)
- [📊 Dashboard Preview](#-dashboard-preview)
- [🏗️ Project Structure](#️-project-structure)
- [🔄 Project Workflow](#-project-workflow)
- [🗂️ Dataset Description](#️-dataset-description)
- [🗄️ Part A — SQL Analysis](#️-part-a--sql-analysis)
- [📊 Part B — Power BI Dashboard](#-part-b--power-bi-dashboard)
- [📈 Results & Insights](#-results--insights)
- [💡 Business Recommendations](#-business-recommendations)
- [🛠️ Tech Stack](#️-tech-stack)
- [▶️ How to Run](#️-how-to-run)
- [🏆 Advantages](#-advantages)
- [🚀 Future Improvements](#-future-improvements)
- [📄 License](#-license)
- [👤 Author](#-author)
- [🙏 Acknowledgements](#-acknowledgements)

---

## 📌 Overview

**Turning Losses into Loyalty** is a data analytics project that studies the customer data of a subscription-based service to understand **who is leaving, when they leave, and why**. The project combines **MySQL** for data analysis and **Power BI** for interactive dashboards, giving a complete path from raw data to business decisions.

This project is designed to:
- Practice SQL queries such as `GROUP BY`, `CASE WHEN`, aggregate functions and date functions
- Calculate churn rate across subscription plans and age groups
- Identify high-risk customers using engagement and feedback signals
- Build an interactive Power BI dashboard with KPIs, charts and slicers
- Convert findings into clear, actionable business recommendations

---

## 🎯 Problem Statement

> **Objective:** Analyze subscription customer data to identify churn patterns and find customers who are at risk of leaving.

A subscription business loses revenue every time a customer cancels. The goal of this project is to help the business answer questions like:

| 📂 Business Question | 📄 Type | 🔍 Description |
|----------------------|---------|----------------|
| Active vs Churned | Overview | How many customers stayed and how many left? |
| Plan-wise Churn | Segmentation | Which subscription type loses the most customers? |
| Age-wise Churn | Segmentation | Which age group is most likely to leave? |
| Inactive Customers | Risk Signal | Who has not logged in for 60+ days? |
| Low Engagement | Risk Signal | Who has very few sessions and a poor feedback score? |
| Loyal Customers | Retention | Who are the longest-subscribed customers? |

The goal is to **detect churn early** so the business can act before the customer is gone.

---

## ✨ Key Features

| Feature | Description |
|--------|-------------|
| 🗄️ **SQL Analysis** | 7 analysis queries answering key churn questions |
| 🧮 **Churn Rate Calculation** | Churn percentage by subscription type and age group |
| 🧹 **Dashboard Helper Table** | `ChurnData` table with `AgeGroup`, `DaysSinceLastLogin` and `Status` columns |
| 📊 **Interactive Dashboard** | Power BI report with KPI cards, charts and slicers |
| 🎛️ **Slicers / Filters** | Filter by Age Group, Gender and Subscription Type |
| ⚠️ **Risk Identification** | Finds inactive and low-engagement customers |
| 💡 **Actionable Insights** | Clear recommendations for retention strategy |
| 📝 **Summary Report** | Findings documented in `ChurnSummary.txt` |

---

## 📊 Dashboard Preview

![Turning Losses into Loyalty - Churn Risk Analysis Dashboard](images/dashboard.png)

---

## 🏗️ Project Structure

```
📦 churn-risk-analysis/
│
├── 📄 CustomerSubscriptions.csv   ← Raw dataset (10,000 rows)
│
├── 📄 ChurnData.csv               ← Prepared data used in the dashboard
│
├── 📄 ChurnAnalysis.sql           ← MySQL setup + analysis queries
│
├── 📊 ChurnDashboard.pbix         ← Power BI dashboard file
│
├── 📄 ChurnSummary.txt            ← Written summary of findings
│
├── 🖼️ images/
│   └── dashboard.png              ← Dashboard screenshot
│
└── 📄 README.md                   ← Project documentation
```

---

## 🔄 Project Workflow

```
Raw Data (CustomerSubscriptions.csv)
              │
              ▼
┌─────────────────────────────┐
│   Load Data into MySQL      │  ← CREATE TABLE + LOAD DATA LOCAL INFILE
└────────────┬────────────────┘
             │
             ▼
┌─────────────────────────────┐
│   Run Analysis Queries      │  ← Q1 to Q7 (churn, feedback, inactivity)
└────────────┬────────────────┘
             │
             ▼
┌─────────────────────────────┐
│   Create ChurnData Table    │  ← AgeGroup, DaysSinceLastLogin, Status
└────────────┬────────────────┘
             │
             ▼
┌─────────────────────────────┐
│   Build Power BI Dashboard  │  ← KPIs, charts, slicers
└────────────┬────────────────┘
             │
             ▼
┌─────────────────────────────┐
│   Insights & Suggestions    │  ← ChurnSummary.txt
└─────────────────────────────┘
```

---

## 🗂️ Dataset Description

> *The dataset is AI-generated practice data and contains 10,000 customer records.*

| Column | Type | Description |
|--------|------|-------------|
| `CustomerID` | INT | Unique ID of the customer (Primary Key) |
| `Name` | VARCHAR(100) | Name of the customer |
| `Age` | INT | Age of the customer |
| `Gender` | VARCHAR(10) | Male / Female / Other |
| `SubscriptionType` | VARCHAR(20) | Monthly / Quarterly / Yearly |
| `SubscriptionDate` | DATE | Date when the customer subscribed |
| `LastLoginDate` | DATE | Date of the customer's last login |
| `TotalSessions` | INT | Total number of sessions used |
| `FeedbackScore` | INT | Feedback rating given by the customer |
| `IsChurned` | TINYINT | `1` = Churned, `0` = Active |

**Extra columns created in the `ChurnData` helper table:**

| Column | Logic |
|--------|-------|
| `AgeGroup` | Age bucketed into `18-25`, `26-35`, `36-45`, `46-55`, `56+` |
| `DaysSinceLastLogin` | `DATEDIFF(CURDATE(), LastLoginDate)` |
| `Status` | `'Churned'` if `IsChurned = 1`, else `'Active'` |

---

## 🗄️ Part A — SQL Analysis

### 📝 1. Database Setup

```sql
CREATE DATABASE IF NOT EXISTS churn_db;
USE churn_db;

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
```

---

### 🗺️ 2. Queries — Overview

| Query | Question Answered | Logic Used |
|-------|-------------------|------------|
| 1️⃣ Q1 | Active vs Churned by Subscription Type | `SUM(CASE WHEN ...)` + `GROUP BY` |
| 2️⃣ Q2 | Average Feedback by Plan and Gender | `AVG()` + `GROUP BY` two columns |
| 3️⃣ Q3 | Low sessions and low feedback customers | `WHERE` with `AND` |
| 4️⃣ Q4 | Customers inactive for 60+ days | `DATE_SUB(CURDATE(), INTERVAL 60 DAY)` |
| 5️⃣ Q5 | Churn rate by Subscription Type | `SUM(IsChurned) * 100.0 / COUNT(*)` |
| 6️⃣ Q6 | Top 10 longest subscriptions | `ORDER BY ... LIMIT 10` + `DATEDIFF` |
| 7️⃣ Q7 | Age group-wise churn | `CASE WHEN Age BETWEEN ...` |

---

### 🔺 3. Q1 — Active vs Churned by Subscription Type

```sql
SELECT SubscriptionType,
       SUM(CASE WHEN IsChurned = 0 THEN 1 ELSE 0 END) AS Active_Customers,
       SUM(CASE WHEN IsChurned = 1 THEN 1 ELSE 0 END) AS Churned_Customers
FROM CustomerSubscriptions
GROUP BY SubscriptionType;
```

---

### ⭐ 4. Q2 — Average Feedback Score by Plan and Gender

```sql
SELECT SubscriptionType, Gender, ROUND(AVG(FeedbackScore),2) AS Avg_Feedback
FROM CustomerSubscriptions
GROUP BY SubscriptionType, Gender
ORDER BY SubscriptionType, Gender;
```

---

### ⚠️ 5. Q3 — Low Engagement Customers (High Risk)

> Customers with fewer than 5 sessions **and** feedback below 5.

```sql
SELECT *
FROM CustomerSubscriptions
WHERE TotalSessions < 5 AND FeedbackScore < 5;
```

---

### 😴 6. Q4 — Customers Inactive for 60+ Days

```sql
SELECT *
FROM CustomerSubscriptions
WHERE LastLoginDate < DATE_SUB(CURDATE(), INTERVAL 60 DAY);
```

---

### 📉 7. Q5 — Churn Rate by Subscription Type

```sql
SELECT SubscriptionType,
       COUNT(*) AS Total_Customers,
       SUM(IsChurned) AS Churned,
       ROUND(SUM(IsChurned)*100.0/COUNT(*),2) AS Churn_Rate_Percent
FROM CustomerSubscriptions
GROUP BY SubscriptionType;
```

---

### 🏅 8. Q6 — Top 10 Longest Subscriptions

```sql
SELECT CustomerID, Name, SubscriptionType, SubscriptionDate,
       DATEDIFF(CURDATE(), SubscriptionDate) AS Days_Subscribed
FROM CustomerSubscriptions
ORDER BY SubscriptionDate ASC
LIMIT 10;
```

---

### 👥 9. Q7 — Age Group-wise Churn

```sql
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
```

---

### 🧹 10. Dashboard Helper Table

```sql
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
```

**Key Concepts Used:**

| Concept | Detail |
|---------|--------|
| 🔁 `GROUP BY` | Groups customers by plan, gender or age group |
| 🔀 `CASE WHEN` | Creates age groups and status labels |
| ➕ Aggregates | `COUNT`, `SUM`, `AVG`, `ROUND` |
| 📅 Date Functions | `CURDATE()`, `DATE_SUB()`, `DATEDIFF()` |
| 🧱 `CREATE TABLE AS SELECT` | Builds the helper table for Power BI |

---

## 📊 Part B — Power BI Dashboard

---

<div align="center">
  <img src="dashboard.png" alt="Churn Risk Analysis Dashboard" width="900"/>
</div>

---

### 🖼️ 11. Dashboard Components

| Visual | Type | What It Shows |
|--------|------|---------------|
| **Total Customers** | KPI Card | Total number of customers (10K) |
| **Avg Feedback Score** | KPI Card | Average feedback score (6.47) |
| **Avg Days Since Last Login** | KPI Card | Average inactivity in days (67.10) |
| **% Churned** | KPI Card | Overall churn percentage (35.27%) |
| **Total Customers by Status** | Donut Chart | Active (64.73%) vs Churned (35.27%) |
| **% Churned by Sub Month** | Line Chart | Churn trend by subscription month |
| **% Churned by SubscriptionType** | Bar Chart | Churn rate for Monthly, Quarterly, Yearly |
| **Status, TotalSessions and FeedbackScore** | Scatter Plot | Relationship between sessions, feedback and status |
| **AgeGroup / Gender / SubscriptionType** | Slicers | Filters to explore any customer segment |

---

### 🎨 12. Dashboard Design

- 🎨 Red / maroon colour theme to highlight churn and risk
- 🔢 KPI cards on top for a quick overview
- 🎛️ Slicers on the left so any chart can be filtered instantly
- 📊 Charts arranged from overview (donut, trend) to detail (plan, scatter)

---

## 📈 Results & Insights

### 1️⃣ Overall Churn

- Out of **10,000** customers, **3,527** have churned (**35.27%**) and **6,473** are still active.
- More than **1 in 3** customers is leaving.

### 2️⃣ Churn by Subscription Type

| Subscription Type | Churn Rate |
|-------------------|-----------|
| 🔴 Monthly | **46.23%** |
| 🟠 Quarterly | 28.49% |
| 🟢 Yearly | 17.60% |

- Monthly customers alone contribute **2,336** of the 3,527 churned customers.
- Longer commitment means higher loyalty.

### 3️⃣ Churn by Age Group

| Age Group | Churn Rate |
|-----------|-----------|
| 🔴 18–25 | **43.25%** |
| 26–35 | 33.80% |
| 36–45 | 33.44% |
| 46–55 | 26.53% |
| 56+ | 28.35% |

- Younger customers churn the most, and churn generally falls with age.
- The **56+** group has only **127** customers, so its result is less reliable.

### 4️⃣ Engagement & Risk

- 😴 **3,561** customers have not logged in for the past 60 days.
- ⚠️ **118** customers have fewer than 5 sessions and feedback below 5 — contact these first.
- ⭐ Average feedback is almost the same across plans and genders (about **6.4 to 6.7**), so low feedback is an **individual** problem, not a group problem.

---

## 💡 Business Recommendations

| 🎯 Target Group | 💡 Suggested Action |
|-----------------|--------------------|
| 📅 **Monthly plan customers** | Offer discounts or bonus sessions to move them to Yearly / Quarterly plans |
| 👶 **Age group 18–25** | Run onboarding programs and student offers |
| 😴 **Inactive 60+ days** | Send reminders, special offers or a free consultation |
| ⚠️ **Low engagement customers** | Prioritize them for personal outreach |
| ⭐ **Feedback below 5** | Call or survey them to fix problems early |

---

## 🛠️ Tech Stack

| Tool | Version | Purpose |
|------|---------|---------|
| 🐬 **MySQL** | 8.0 | Database, data loading and analysis queries |
| 📊 **Power BI Desktop** | Latest | Interactive dashboard and visualization |
| 📄 **CSV** | — | Source and prepared data files |
| 📝 **Markdown** | — | Project documentation |

---

## ▶️ How to Run

**1. Clone the repository**
```bash
git clone https://github.com/isamaliya16/your-repo-name.git
cd your-repo-name
```

**2. Start MySQL with local file loading enabled**
```bash
mysql -u root -p --local-infile=1
```

**3. Update the CSV path in `ChurnAnalysis.sql`**
```sql
LOAD DATA LOCAL INFILE 'path/to/CustomerSubscriptions.csv'
```

**4. Run the SQL script**
```sql
source ChurnAnalysis.sql;
```

**5. Open the dashboard**
- Open `ChurnDashboard.pbix` in **Power BI Desktop**
- If needed, refresh the data source using `ChurnData.csv`

---

## 🏆 Advantages

| Advantage | Detail |
|-----------|--------|
| 🎓 **Beginner Friendly** | Covers SQL basics and dashboard building in one project |
| 🔄 **End-to-End** | From raw CSV to final business recommendations |
| 📊 **Visual Storytelling** | Dashboard makes churn patterns easy to understand |
| 🎛️ **Interactive** | Slicers let users explore any customer segment |
| 💼 **Business Focused** | Insights are turned into practical actions |
| 🧪 **Extensible** | Easy to add new queries, charts or prediction models |
| 📖 **Readable Code** | Simple and well-structured SQL queries |

---

## 🚀 Future Improvements

- 🤖 Build a **churn prediction model** using Python / machine learning
- 📈 Add **customer lifetime value (CLV)** analysis
- 🧩 Create **customer segments** using RFM analysis
- ⏱️ Automate data refresh with a scheduled pipeline
- 📱 Publish the dashboard to **Power BI Service** for sharing

---

## 📄 License

This project is licensed under the **MIT License** — see the [LICENSE](LICENSE) file for full details.

```
MIT License — Free to use, modify, and distribute with attribution.
```

> ℹ️ *Note: The dataset is AI-generated for practice purposes and does not contain real customer information.*

---

## 👤 Author

<div align="center">

### Krinal Dholakiya

[![GitHub](https://img.shields.io/badge/GitHub-krinaldholakiya-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/krinaldholakiya)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-Connect-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/krinaldholakiya-686533312/)

> *"Data tells you why customers leave — loyalty is what you build with it."*

**🎓 Role:** Data Analytics Enthusiast \
**📍 Location:** India\
**🛠️ Skills:** SQL · MySQL · Power BI · Data Analysis · Dashboard Design

</div>

---

## 🙏 Acknowledgements

Special thanks to the following resources and communities that made this project possible:

- 📚 [MySQL Documentation](https://dev.mysql.com/doc/) — Official MySQL reference
- 📊 [Microsoft Power BI Docs](https://learn.microsoft.com/power-bi/) — Dashboard and visual guides
- 🧮 [W3Schools SQL](https://www.w3schools.com/sql/) — Beginner SQL reference
- 📖 [Kaggle Learn](https://www.kaggle.com/learn) — Data analysis courses
- 💬 [Stack Overflow Community](https://stackoverflow.com/) — Problem-solving support

---

<div align="center">

---

*Made with ❤️ and ☕ — Last updated: 8 December, 2026*

</div>

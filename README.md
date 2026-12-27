# Bank Marketing Campaign Analysis | MySQL & Power BI

## 1. Project Overview

This project focuses on analyzing bank marketing campaign data to understand customer responses to term deposit campaigns and identify the factors influencing subscription decisions.

Using MySQL and Power BI, I performed SQL-based business analysis, created calculated columns and DAX measures, and developed an interactive dashboard to explore customer demographics, campaign performance, contact strategies, and subscription trends.

## 2. Dataset Information

- **Dataset:** `bank-marketing dataset.csv`
- **Total Records:** 4,119
- **Total Columns:** 21
- **Target Variable:** `y` (Yes/No)
- **SQL Table Name:** `bank_marketing`

The dataset contains customer demographic information, financial details, marketing contact information, campaign history, and economic indicators.

## 3. Tools & Technologies

- **MySQL:** SQL queries and business analysis
- **Power BI:** Interactive dashboard development
- **DAX:** Measures and calculated columns
- **Power Query:** Data inspection and preparation

## 4. Project Workflow

### Step 1: Data Understanding
- Explored the dataset and understood its 21 columns.
- Identified customer demographics, campaign-related attributes, and the target variable.
- Created the `bank_marketing` table in MySQL.

### Step 2: SQL Analysis Using MySQL

Developed and executed SQL queries to answer 12 business questions:

1. How many total customers are present in the dataset?
2. How many customers subscribed to the term deposit, and how many did not?
3. What is the overall term deposit subscription rate?
4. Which job category has the highest subscription rate?
5. Which age group has the highest subscription rate?
6. Which education category has the highest subscription rate?
7. Which marital status category has the highest subscription rate?
8. Which contact method has the highest term deposit subscription rate?
9. During which month was the highest term deposit subscription rate recorded?
10. How does the number of contacts during the current campaign affect the subscription rate?
11. How does the outcome of the previous campaign influence the subscription rate?
12. What is the average call duration for customers who subscribed versus those who did not?

**SQL concepts used:**
- SELECT and WHERE
- COUNT and aggregate functions
- GROUP BY and ORDER BY
- CASE WHEN statements
- Subqueries
- Conditional aggregation
- Percentage calculations

### Step 3: Power BI Dashboard Development

Created an interactive dashboard titled:

**Bank Marketing Campaign Analysis Dashboard**

#### DAX Measures
- Average Call Duration

#### Calculated Columns
- Age Group – Categorized customers into different age ranges.
- Campaign Contact Group – Grouped customers based on the number of contacts during the current campaign.
- Subscription Status – Converted the subscription response into a meaningful status.
- Month Sort – Created a sorting column to arrange months chronologically.

#### Sorting
- Created a custom Age Group Sort column to display age groups in the correct numerical order in the dashboard.

#### Dashboard Visualizations
- KPI cards to display important campaign metrics.
- Donut chart to visualize subscription distribution.
- Bar and column charts to compare subscription rates across customer segments and campaign attributes.
- Interactive slicers for Job, Education, Marital Status, and Month.

## 5. Business Insights

The analysis focuses on identifying:

- Customer segments with higher term deposit subscription rates.
- Differences in subscription behavior across age groups.
- The relationship between education and subscription decisions.
- How marital status relates to customer responses.
- Which communication method performs better.
- Monthly variations in campaign subscription rates.
- The relationship between campaign contact frequency and subscription rates.
- Whether previous campaign outcomes influence current subscriptions.
- Differences in average call duration between subscribed and non-subscribed customers.

## 6. Skills Demonstrated

MySQL | SQL | Data Analysis | Business Intelligence | Power BI | DAX | Data Visualization | Data Interpretation | Dashboard Development

## 7. Conclusion

This project provided an opportunity to apply SQL and Power BI to a real-world bank marketing dataset. Through SQL analysis and interactive dashboard development, I explored customer demographics, campaign performance, and subscription patterns.

The analysis demonstrates how data can be transformed into meaningful business insights to help understand customer behavior and evaluate marketing campaign effectiveness.

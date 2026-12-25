# Olist e-commerce
End-to-end analysis of 99k+ Olist e-commerce orders using SQL, Python and Power BI: sales trends, customer retention, and delivery performance.
# Olist E-commerce Analytics

## Problem
Analysing Olist marketplace orders (2016-2018) to answer business
questions on sales, customer retention and delivery performance.

## Dataset
Brazilian E-Commerce Public Dataset by Olist (Kaggle).
99,441 orders from about 96,096 unique customers. Amounts are in R$.

## Tools
SQL (SQLite), Python (pandas), Power BI (DAX)

## Business Questions
1. How does monthly revenue change over time?
2. Which product categories bring the most revenue?
3. How many customers buy again?
4. How late are deliveries, and does lateness affect review scores?
5. Which states bring the most orders?

## Data notes
- Data runs from Sept 2016 to Oct 2018. Early months (Sept-Dec 2016) and Oct 2018 have very few orders, so trends use Jan 2017 to Aug 2018.
- Revenue counts only `delivered` orders and uses item price (freight excluded).
- 8 orders marked `delivered` have no delivery date; they are excluded from delivery-time analysis.

## Findings so far
- Revenue is spread across many categories. The top category (health_beauty) brings 9.5% of revenue, the top 3 bring 26.2% and the top 10 bring 63.2%.
- About 3,345 of 99,441 orders come from customers who had ordered before, so repeat buying looks low. Exact repeat-customer analysis is in progress.

## Status
In progress: SQL analysis. Python, Power BI dashboard and final insights to follow.
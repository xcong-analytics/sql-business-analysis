# Business Performance & Workforce Analysis

## Project Overview
This project demonstrates advanced SQL skills through business analysis queries 
on employee compensation and customer order data. Queries are designed to mirror 
real-world business intelligence tasks.

## Key Analyses

### Workforce Analysis (sql_hr)
1. **Salary Structure by Job Title** — Average, min, and max compensation across roles
2. **Individual vs. Peer Salary Comparison** — Window function to flag employees 
   earning above or below their job title average
3. **Salary Quartile Segmentation** — NTILE to rank employees into compensation tiers

### Customer Analysis (sql_store)
4. **High-Value Customer Ranking** — CTE + JOIN to identify top customers by order volume
5. **Month-over-Month Order Trend** — LAG function to track monthly order changes

## SQL Skills Demonstrated
- Window Functions: `AVG OVER`, `RANK`, `NTILE`, `LAG`
- Common Table Expressions (CTE)
- Multi-table JOIN
- Date functions and time-series analysis
- Aggregation and subqueries

## Tools
- MySQL 8.0
- MySQL Workbench

## Data Source
Practice database from [Mosh Hamedani's MySQL course](https://codewithmosh.com), 
used for demonstrating SQL query techniques.

-- ================================================
-- Business Performance & Workforce Analysis
-- Data: sql_hr + sql_store (MySQL practice database)
-- ================================================

-- Query 1: Average salary by job title
-- Identify compensation structure across roles
SELECT 
    job_title,
    COUNT(*) AS employee_count,
    ROUND(AVG(salary), 0) AS avg_salary,
    MIN(salary) AS min_salary,
    MAX(salary) AS max_salary
FROM sql_hr.employees
GROUP BY job_title
ORDER BY avg_salary DESC;

-- Query 2: Individual salary vs. position average (Window Function)
-- Flag employees earning above or below their peer group average
SELECT 
    first_name,
    last_name,
    job_title,
    salary,
    ROUND(AVG(salary) OVER (PARTITION BY job_title), 0) AS avg_salary_by_title,
    salary - ROUND(AVG(salary) OVER (PARTITION BY job_title), 0) AS diff_from_avg
FROM sql_hr.employees
ORDER BY job_title, diff_from_avg DESC;

-- Query 3: Salary ranking and quartile segmentation (Window Function)
-- Segment employees into salary quartiles for compensation review
SELECT 
    first_name,
    last_name,
    job_title,
    salary,
    RANK() OVER (ORDER BY salary DESC) AS salary_rank,
    NTILE(4) OVER (ORDER BY salary DESC) AS salary_quartile
FROM sql_hr.employees;

-- Query 4: Customer order summary with ranking (CTE + JOIN)
-- Identify high-value customers based on order volume
WITH customer_spending AS (
    SELECT 
        customer_id,
        COUNT(*) AS total_orders,
        SUM(status) AS completed_orders
    FROM sql_store.orders
    GROUP BY customer_id
)
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    cs.total_orders,
    cs.completed_orders,
    RANK() OVER (ORDER BY cs.total_orders DESC) AS order_rank
FROM sql_store.customers c
JOIN customer_spending cs ON c.customer_id = cs.customer_id
ORDER BY total_orders DESC;

-- Query 5: Month-over-month order trend (LAG Window Function)
-- Track monthly order volume changes to identify growth patterns
SELECT 
    YEAR(order_date) AS order_year,
    MONTH(order_date) AS order_month,
    COUNT(*) AS total_orders,
    LAG(COUNT(*)) OVER (ORDER BY YEAR(order_date), MONTH(order_date)) AS prev_month_orders,
    COUNT(*) - LAG(COUNT(*)) OVER (ORDER BY YEAR(order_date), MONTH(order_date)) AS mom_change
FROM sql_store.orders
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY order_year, order_month;
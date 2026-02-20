/*
Question: Where is the company generating revenue and how does it evolve over time?

- Calculate total revenue
- Identify top revenue-generating countries
- Analyze monthly revenue trends

Why?
Understanding revenue distribution and time trends helps identify
core markets and seasonal patterns.
*/

-- Total revenue
SELECT SUM(amount) AS total_revenue
FROM sales_clean; 

-- Revenue by country 
SELECT 
    country, 
    SUM(amount) AS total_revenue
FROM sales_clean
GROUP BY country
ORDER BY total_revenue DESC;

-- Monthly revenue trend
SELECT
  year,
  month,
  SUM(amount) AS monthly_revenue
FROM sales_clean
GROUP BY year, month
ORDER BY year, month;
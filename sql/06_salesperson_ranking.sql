/*
Question: Who are the top-performing salespeople by revenue?

Why?
Ranking allows easy comparison and supports incentive and performance analysis.
*/

SELECT
  sales_person,
  SUM(amount) AS total_revenue,
  RANK() OVER (ORDER BY SUM(amount) DESC) AS revenue_rank
FROM sales_clean
GROUP BY sales_person
ORDER BY revenue_rank;
/*
Question: Which sales_person drive the most value for the business?

- Rank sales_person by total revenue
- Compare efficiency using revenue_per_box
- Identify differences between volume and profitability

Why?
High revenue does not always mean high efficiency. Evaluating
performance from multiple perspectives reveals true contributors.
*/


-- Total revenue by salesperson
SELECT
  sales_person,
  SUM(amount) AS total_revenue
FROM sales_clean
GROUP BY sales_person
ORDER BY total_revenue DESC;

-- Efficiency analysis
SELECT
  sales_person,
  SUM(amount) AS total_revenue,
  SUM(boxes_shipped) AS total_boxes,
  ROUND(AVG(revenue_per_box), 2) AS avg_revenue_per_box
FROM sales_clean
GROUP BY sales_person
ORDER BY avg_revenue_per_box DESC;

-- Revenue by product form
SELECT
  product_type,
  SUM(amount) AS total_revenue
FROM sales_clean
GROUP BY product_type
ORDER BY total_revenue DESC;

-- Efficiency by product form
SELECT
  product_type,
  ROUND(AVG(revenue_per_box), 2) AS avg_revenue_per_box
FROM sales_clean
GROUP BY product_type
ORDER BY avg_revenue_per_box DESC;

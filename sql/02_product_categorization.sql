/*
Question: How can we consistently categorize products for analysis?

- Classify products based on naming patterns
- Focus on physical form rather than flavor
- Minimize uncategorized ("Other") records
- Validate full coverage of all records

Why?
Product-level data can be fragmented. Creating a structured product_type
dimension enables higher-level revenue and efficiency analysis across categories.
*/
ALTER TABLE sales_clean
ADD COLUMN product_type TEXT;

UPDATE sales_clean
SET product_type = 
    CASE 
        WHEN product ILIKE '%bar%' THEN 'Bars'
        WHEN product ILIKE '%cube%' THEN 'Cubes'
        WHEN product ILIKE '%bite%' THEN 'Bites'
        WHEN product ILIKE '%syrup%' THEN 'Syrup'
        WHEN product ILIKE '%choc%' THEN 'Chocolate'
        WHEN product ILIKE '%drink%' THEN 'Sweet drink'
        ELSE 'Other'
    END;


-- Validation: check distribution of products by form
SELECT 
    product_type,
    SUM(boxes_shipped) AS product_qty
FROM sales_clean
GROUP BY product_type
ORDER BY product_qty DESC;
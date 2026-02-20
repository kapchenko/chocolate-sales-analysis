/*
Question: How can raw sales data be transformed into an analysis-ready dataset?

- Standardize inconsistent date and revenue formats
- Remove currency symbols and thousand separators
- Convert fields to appropriate data types
- Create derived features for time and efficiency analysis

Why?
Raw datasets often contain formatting inconsistencies.
This step ensures reliable and structured data for accurate business analysis.
*/


DROP TABLE IF EXISTS sales;

CREATE TABLE sales (
    sales_person TEXT,
    country TEXT,
    product TEXT,
    date_raw TEXT,
    amount_raw TEXT,
    boxes_shipped INTEGER
);

-- Import raw CSV data
-- \copy sales FROM 'path/to/Chocolate_Sales.csv' ...

-- Raw data contains currency symbols and non-standard date formats
-- Cleaning data for deeper analysis 
DROP TABLE IF EXISTS sales_clean;

CREATE TABLE sales_clean AS
SELECT
    sales_person,
    country,
    product,
    TO_DATE(date_raw, 'DD-Mon-YY') AS date,
    REPLACE(REPLACE(amount_raw, '$', ''), ',', '')::NUMERIC(10,2) AS amount,
    boxes_shipped
FROM sales;


-- Adding additional columns for deeper analysis throughout different timlines
ALTER TABLE sales_clean
ADD COLUMN year INTEGER,
ADD COLUMN month INTEGER,
ADD COLUMN revenue_per_box NUMERIC(10,2);

-- Extract data info separatly for new additional columns
UPDATE sales_clean
SET
  year = EXTRACT(YEAR FROM date),
  month = EXTRACT(MONTH FROM date),
  revenue_per_box = amount / NULLIF(boxes_shipped, 0);


SELECT * FROM sales_clean;
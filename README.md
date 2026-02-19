# Chocolate Sales Analysis 🍫

## Overview
This project analyzes chocolate sales data to uncover revenue drivers, product performance,
and seasonal trends. The analysis was performed using SQL for data preparation,
Excel for validation, and Tableau for interactive visualization.

## Tools Used
- PostgreSQL (data cleaning & transformation)
- Excel (data validation & pivot analysis)
- Tableau Public (interactive dashboard)

## Data Preparation
Raw sales data contained inconsistent date formats and currency symbols.
SQL was used to:
- Standardize dates
- Clean revenue values
- Create derived fields (year, month, revenue per box)
- Categorize products by form

## Key Insights
- Chocolate products generate the highest overall revenue
- Revenue peaks in Jan & Jun, dip in Apr, indicating seasonality
- Average price per box is ~$105
- Country-level revenue distribution is relatively balanced

## Dashboard
🔗 Tableau Public link: https://public.tableau.com/views/chocolate_sales_dashboard/Dashboard1?:language=en-US&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link 

The dashboard allows filtering by country and product type,
while keeping the monthly revenue trend fixed for comparison.

## Data Source
Raw data was downloaded from Kaggle.

This dataset is publicly available and used for learning and portfolio demonstration purposes: https://www.kaggle.com/datasets/saidaminsaidaxmadov/chocolate-sales


## Files
- `/sql` – data transformation & analysis queries
- `/excel` – exploratory analysis & validation
- `/tableau` – final dashboard
- `/data` – raw and cleaned datasets

## Author
Polina Kapchenko

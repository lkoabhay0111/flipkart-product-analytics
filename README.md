# Flipkart Product Analytics

## Project Overview
This project analyzes Flipkart-style product data to understand pricing, discounts, ratings, categories, seller cities, and payment modes.  
The work was done end to end, starting from raw data and finishing with an interactive dashboard.

## Tools Used
- Python  
- MySQL  
- Power BI  

## Project Workflow

### Python
- Loaded the raw CSV file  
- Checked missing values and data types  
- Cleaned and standardized the data  
- Created calculated columns such as price_after_discount  
- Prepared clean data for database storage  

### MySQL
- Stored the cleaned data in MySQL  
- Wrote SQL queries to answer business questions like:
  - Average price and rating by category  
  - Product count and discount analysis  
  - Top-rated and premium underperforming products  
  - Discount impact on ratings  
  - Category contribution to total products  

### Power BI
- Connected Power BI directly to MySQL  
- Built a 2-page dashboard  

Page 1:
- KPI cards  
- Category performance  
- Discount and rating analysis  

Page 2:
- Seller distribution by city (map)  
- Payment mode analysis  
- Product-level details table  

## Key Insights
- Higher discounts do not always lead to higher ratings  
- A few categories dominate the product listings  
- Sellers are concentrated in major cities  
- Some products are strong candidates for promotion  
- Payment preferences vary across products  

## Why This Project
This project focuses on real analytics work:
- Proper data cleaning  
- Meaningful SQL analysis  
- Clear and simple dashboard design  

It follows a workflow similar to real-world data analyst projects.

## Folder Structure
data/        → dataset  
python/      → data cleaning notebook  
sql/         → SQL analysis queries  
powerbi/     → Power BI dashboard  

## Conclusion
This project helped me practice end-to-end data analysis using Python, MySQL, and Power BI with a focus on business understanding.

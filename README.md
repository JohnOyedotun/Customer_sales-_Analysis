 Customers_sales_Analysis
 Customer and Sales Performance Analysis Using SQL

 1. Project Overview

This project focuses on analysing customer purchasing behaviour, sales performance and revenue trends using MySQL.

The analysis uses three datasets: Customers, Orders and Products. The datasets were initially stored separately and were combined using SQL JOIN operations to create a comprehensive dataset for business analysis.

The main objective was to transform raw transaction data into meaningful business insights that can support management decision-making.

 2. Business Objectives

The analysis was designed to:

 Combine customer, order and product datasets using SQL JOINs.
 Calculate total sales revenue.
 Identify the highest-revenue product categories.
 Analyse revenue performance across different cities.
 Examine customer purchasing behaviour.
 Analyse payment method preferences.
 Identify customers who have not placed any orders.
 Examine monthly revenue trends over time.

 3. Tools Used

 MySQL
 SQL
 CSV datasets

4. Dataset Description

The project uses three datasets:


 Customers = 1,200 , Customer demographics and loyalty information 
 Orders = 4,000 , Customer purchase transactions 
 Products = 80 , Product details, categories and prices 

 5. Data Integration and Preparation

The three datasets were combined using LEFT JOIN operations.

The relationships used were:

 Customers.customer_id = Orders.customer_id
 Orders.product_id = Products.product_id

A calculated revenue column was created using:

 Revenue = Quantity × Product Price

This calculation was necessary because the original Orders dataset did not contain a revenue column.

The combined dataset contained 4,000 records.

 6. SQL Analysis and Key Findings

 6.1 Total Revenue

Total revenue was calculated by multiplying the quantity purchased by the corresponding product price.

Total Revenue: £1,644,817.71

 6.2 Revenue by Product Category

 Home generated the highest revenue, followed by Sports.

6.3 Revenue by City

Top-performing city: Sheffield

Sheffield recorded the highest revenue among the cities represented in the dataset.

 6.4 Orders by Payment Method
|
 Cash was the most frequently used payment method.


 6.5 Customers Without Orders

The analysis identified 51 registered customers who had not placed any orders.

This presents an opportunity to investigate customer engagement and potential barriers to purchasing.

 6.6 Top Five Products by Revenue

 Smart Watch 42 generated the highest revenue among the products analysed.

 6.7 Average Quantity per Order

 The average quantity purchased per order was approximately 2.97 units.

6.8 Monthly Revenue Trend Analysis

Monthly revenue was analysed using the order date, product price and quantity purchased.

The DATE_FORMAT() function was used to extract the year and month, while GROUP BY was applied to aggregate revenue by month.

Key findings

- January 2024 recorded the highest monthly revenue of £127,940.85.
- November 2023 recorded the lowest revenue among complete months, at £80,302.82.
- Revenue increased from £93,131.93 in December 2023 to £127,940.85 in January 2024.
- Monthly revenue fluctuated throughout the analysis period.
- May 2024 recorded £54,289.61, but the dataset only covers transactions up to 15 May, making it an incomplete month.

The analysis highlights the importance of monitoring revenue performance over time rather than relying only on total sales figures.

 7. Business Recommendations

Based on the analysis, the following recommendations are proposed:

1. Product performance:*Investigate the factors contributing to the strong revenue performance of the Home and Sports categories.
2. Customer retention: Evaluate the loyalty programme to understand why non-loyalty customers generated higher total revenue.
3. Customer engagement: Consider targeted engagement strategies for customers who have not made purchases.
4. Geographical performance: Investigate the factors contributing to Sheffield's leading revenue performance.
5. Revenue monitoring:Monitor monthly revenue trends to identify changes in sales performance and investigate possible seasonal patterns.


 8. SQL Skills Demonstrated

 Data integration using LEFT JOIN.
 Table aliases.
 Data aggregation using GROUP BY.
 Revenue calculations using mathematical expressions.
 Sorting and ranking using ORDER BY.
 Filtering using WHERE and IS NULL.
Aggregate functions including SUM(), COUNT() and AVG().
 Date formatting and monthly aggregation using DATE_FORMAT().
 Business performance and customer behaviour analysis.




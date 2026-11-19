
# Northwind Trading Company: Sales and Operations Analysis


## Project Overview

This project analyses sales and operational data from Northwind Trading Company, a wholesale distribution business. Using PostgreSQL, I explored the company's data to understand sales performance, product trends, customer purchasing behaviour, employee performance, and shipping operations.

The analysis involved writing SQL queries to answer 36 business questions and identify useful insights that can support business decision-making.


## Business Problem

Northwind Trading Company needs a clearer understanding of its sales performance and daily operations. Without analysing its historical data, it may be difficult to identify high-performing products, understand customer purchasing patterns, evaluate employee contributions, and monitor shipping performance.

The business needs a data analysis to identify performance trends, highlight operational challenges, and provide recommendations for improvement.


## Project Objectives

The objectives of this project are to:

- Analyse overall sales performance and revenue trends.
- Identify top-performing and low-performing products and categories.
- Examine customer purchasing behaviour and revenue contribution.
- Evaluate employee performance using order volume and revenue.
- Assess shipping performance, delivery timelines, and freight costs.
- Provide business insights and recommendations based on the findings.


## Tools Used

- **PostgreSQL:** Used for database management, querying, and analysis.
- **SQL:** Used to analyse the data and answer the 36 business questions.
- **Visual Studio Code (VS Code):** Used to organise and manage the SQL project files.


## Dataset Overview

The project uses the Northwind dataset, which contains historical sales and operational records for a fictional wholesale distribution company.

The database consists of seven tables:

- **Customer:** Contains customer and company information.
- **Product:** Contains product details and unit prices.
- **Categories:** Contains product category information.
- **Orders:** Contains order dates, customer details, employee id, and shipping information.
- **Order Detail:** Contains products purchased, quantities, unit prices, and discounts for each order.
- **Employee:** Contains employee information.
- **Shipper:** Contains shipping company information.


## Database Setup and Data Preparation

The Northwind dataset was imported into PostgreSQL, where the database tables were created and organised.

The setup process involved:

- Creating the database and required tables.
- Establishing primary key and foreign key relationships.
- Importing the CSV files into their respective tables.
- Verifying table structures, record counts, and relationships to ensure the database was ready for analysis.

The dataset was already cleaned before the analysis began.


## How to Run This Project
1. **Download the Project:** Clone or download this GitHub repository to your computer.
2. **Create a Database:** Open PostgreSQL using pgAdmin and create a new database for the Northwind project.
3. **Create the Tables:** Open `Database Setup/01_create_tables.sql` in pgAdmin and execute the script to create the seven database tables.
4. **Import the Dataset:** Import each CSV file from the `Dataset` folder into its corresponding PostgreSQL table.
5. **Run the SQL Analysis:** Open the SQL files in the `SQL Analysis` folder and execute the queries to explore sales, products, customers, employees, and shipping performance.


## SQL Business Analysis

The analysis was organised into five business areas, covering 36 business questions.

### 1. Overall Sales Performance (Q1–Q9)
Examined total revenue, order volume, customer count, average order value, monthly revenue trends, and annual performance.

### 2. Product and Category Performance (Q10–Q17)
Analysed revenue by product and category, top- and low-performing products, revenue contribution, and discount patterns.

### 3. Customer Performance and Behaviour (Q18–Q24)
Examined top customers, revenue contribution, country-level performance, purchasing frequency, and inactive customers.

### 4. Employee Performance (Q25–Q29)
Evaluated employee performance using order volume, revenue generated, average order value by employee, and revenue contribution.

### 5. Shipping and Operational Performance (Q30–Q36)
Analysed order distribution across shippers, late shipments, shipping duration, and freight costs.
 

## Key Findings

The analysis revealed the following:

- **Sales Performance:** The company generated total revenue of 1,131,114.86 from 700 orders, with 89 unique customers and 43,182 units sold. The average order value was 1,615.88.
- March 2015 recorded the highest monthly revenue of 90,916.52, while May 2015 recorded the lowest at 5,706.00.
- Revenue increased by 49.07% in 2014 compared with 2013, while it decreased by 29.94% in 2015 compared with 2014. However, 2013 and 2015 cover half of the years.

- **Product Performance:** Beverages and Dairy Products were the highest revenue-generating categories, contributing a combined 40.34% of total revenue.
- The top five products contributed 30.80% of total revenue.
- Orders without discounts generated more revenue and had higher quantities sold than orders with discounts, suggesting that discounted orders did not necessarily generate higher sales.

- **Customer Performance:** The top 10 customers contributed approximately 43% of total revenue, indicating that a significant portion of the company's revenue comes from a relatively small group of customers.

- **Employee Performance:** The top three employees accounted for 57.06% of total revenue, showing that a substantial share of revenue was generated through their sales activities.

- **Shipping Performance:** A total of 162 out of 700 orders (23.14%) were shipped after their required dates. Among the three shipping companies, United Package had the highest late-shipment rate at 24.64%, followed by Speedy Express at 24.27% and Federal Shipping at 20.18%.

## Business Recommendations

Based on the findings, the following actions are recommended:

1. **Improve Shipping Performance:** Investigate the causes of late shipments and review shipping partner performance. Work with shipping companies to identify delays and improve order fulfilment timelines.

2. **Strengthen Customer Retention:** Develop strategies to maintain relationships with high-value customers while encouraging repeat purchases from less active customers. This can help reduce dependence on a small group of customers and support revenue growth.

3. **Optimise Product Performance:** Maintain the availability of high-revenue products while reviewing the performance of lower-revenue products. Identify opportunities to improve product visibility, demand and sales.

4. **Review Employee Performance:** Examine the sales practices of employees with strong revenue and order performance to identify effective approaches that could be shared across the team.

5. **Monitor Sales Trends:** Regularly track revenue and order patterns to identify changes in business performance and support better sales forecasting and inventory planning.


## Conclusion

This project demonstrates how PostgreSQL and SQL can be used to analyse business data and answer practical business questions.

Through the analysis of 36 business questions, I identified important patterns in sales performance, product performance, customer behaviour, employee contributions, and shipping operations.

The findings provided useful insights into the company's performance and formed the basis for the practical business recommendations. The project demonstrates how SQL analysis can support data-driven decision-making and help organisations identify areas for improvements.


## Project Limitations
1. **Profitability Analysis:** The dataset does not contain product cost information. Therefore, profit and profit margins could not be calculated. The analysis focuses on revenue rather than profitability.

2. **Delivery Performance:** The dataset contains order dates, required dates, and shipped dates, but no actual delivery dates. Therefore, the analysis measures shipments made after their required dates rather than confirmed late customer deliveries.

3. **Time Period:** The dataset covers July 2013 to May 2015. Since 2013 and 2015 are partial years, annual revenue comparisons was interpreted with caution.

## Project Screenshots
### 1. Total Revenue
![Total Revenue](Screenshots/01_total_revenue.png)

### 2. Revenue by Year
![Revenue by Year](Screenshots/06_revenue_by_year.png)

### 3. Revenue by Category
![Revenue by Category](Screenshots/07_revenue_by_category.png)

### 4. Top 5 Products by Revenue
![Top 5 Products](Screenshots/08_top_5_products_by_revenue.png)

### 5. Late Shipment Analysis
![Late Shipment Analysis](Screenshots/11_late_shipment.png)



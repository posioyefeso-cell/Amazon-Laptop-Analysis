# Amazon-Laptop-Analysis
This project analyzes Amazon laptop sales data using SQL Server. The database was cleaned and normalized before being used to investigate revenue generation, customer ratings, hardware performance, and operating system trends.

# Objective 
The main purpose of this project is to identify brands and operating systems that generated the most revenue and the main factors that contributed towards it.
Database Design 
The dataset was normalized into LaptopInfo and SalesInfo to separate product attributes from sales-related metrics, improving organization, reducing redundancy, and making future analysis easier.
 
# Data Cleaning
- Standardizing the Dell laptop brand name as there were some rows with the name “DELL” and some with “Dell”
- There were some values classified as unknown, so it was required to change those to null values for accurate aggregation.

# Features Used
- Aggregations
- Joins
- Views
- Functions
- Window Functions 
- Database Design
# Business Questions
- Which brand generated the most revenue and highest rating?
- What types of Hardware generated the most revenue?
- Which Operating System generated the most revenue and highest rating?
# Key Findings
- Dell was the brand that generated the most revenue with HP coming in at second. Dell generated approximately 	71.19 billion more revenue than HP and could be expressed in percentages as 113.5% more than HP. Dell generated substantially more revenue than HP, suggesting Dell products were a major contributor to sales performance in this dataset. Although Dell had the 21st highest rating out of 42 brands in the dataset, while HP was 6th in the rankings. The results suggest that higher revenue does not necessarily correspond with higher customer ratings.

- The CPU type with the most revenue generated was Core i7. Dell produced approximately 13.98x the number of laptops HP produced with this CPU type; this suggests that CPU selection may be associated with revenue performance. The RAM memory with the most revenue was 16GB RAM. Dell dominated HP producing 8.64 times more laptops with Core i7 CPU and 16GB RAM.

- Ultimately, while Dell was significantly below HP in the ratings department, they were superior in everything that had to do with revenue.

- The Operating System with the most revenue generated was Windows 11, having 1.22x that of Windows 11 Home. Windows 11 had far better ratings than Windows 11 Home coming in at 3rd place and 28th place respectively. This indicates a strong overall performance by Windows 11 within the dataset.

# Conclusions
- Although HP achieved significantly higher ratings than Dell, Dell generated substantially more revenue. This suggests that customer ratings alone were not the primary driver of revenue generation within this dataset. In terms of the Operating Systems, selling more laptops using Windows 11 could be one to consider for the future.

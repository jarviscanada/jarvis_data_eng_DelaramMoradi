# Online Store Data Analytics


## Introduction
This project explores and analyzes the London Gift Shop (LGS) online store's data.
LGS has been running online shops for more than a decade, but hasn't had revenue growth in recent years.
This data analysis is for the marketing team of LGS to help them develop targeted marketing campaigns.


The data exploration and analysis covers the number of records, number of clients, invoice date range, number of SKUs,
average invoice amount of non-negative invoices, total revenue, total monthly revenue,
monthly placed and canceled orders, monthly sales data, monthly sales growth, monthly active users,
monthly new and existing users, RFM, and RFM segments.

The LGS data was loaded from a PostgreSQL database running on Docker and also from a CSV file. The initial data exploration
was done using SQL and is documented in a .sql file. The subsequent data analysis is done in a Jupyter Notebook using Python and
Python libraries like Pandas, Matplotlib, SQLAlchemy, and Squarify.


## Implementaion
### Project Architecture

LGS uses an Azure Resource Group, and its transaction data is stored on an Azure SQL Server (for OLTP),
but they cannot provide full access to their data for analysis.
Using ETL, the LGS IT Team created a .sql file including the transaction data from 2009-12-01 to 2011-12-09, removed their clients'
personal information, and provided the file for analysis.
This .sql file is loaded into a PostgreSQL database (for OLAP) provisioned using Docker. Then, the data is loaded into a Jupyter Notebook
for analysis.

Below, you can see a diagram of the architecture of the LGS web app, the data file, the database, and the analysis Notebook.

![LGS-architecture](assets/LGS-architecture.png)


### Data Analytics and Wrangling
- Create a link that points to your Jupyter notebook (use the relative path `./retail_data_analytics_wrangling.ipynb`)
- Discuss how would you use the data to help LGS to increase their revenue (e.g. design a new marketing strategy with data you provided)


## Improvements
- List three improvements that you want to do if you got more time
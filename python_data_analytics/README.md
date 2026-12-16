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

The initial data exploration is documented in [a .sql file](psql/data_explore.sql),
and the data analysis is done in [a Jupyter Notebook](./retail_data_analytics_wrangling.ipynb).

One of the most useful sections of the Jupyter Notebook for the LGS marketing team is the RFM segmentation.
This segmentation can help the marketing team in designing targeted marketing campaigns for different groups of customers
to increase the RFM metrics of each group.

For example, one of the segments is "Potential Loyalists", the customers with very high recency and medium frequency;
the marketing team should aim to increase the frequency of these customers.


## Improvements

If I had more time, I would make the following improvements to the project:


- Use insights from the Jupyter Notebook to provide a comprehensive list of detailed suggestions to the LGS marketing team
- Train machine learning models to predict a customer's RFM metrics after 6 months
- Add annual data comparison to the Jupyter Notebook (currently most sections are monthly data comparison)
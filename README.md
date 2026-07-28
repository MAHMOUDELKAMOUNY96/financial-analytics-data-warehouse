 Financial Analytics Data Warehouse

 Overview

End-to-end Financial Analytics Data Warehouse project built using SQL Server, Python, Amazon S3, and Power BI.

---

 Architecture

```
Python Data Generation
        │
        ▼
SQL Server (OLTP)
        │
        ▼
Python Extract
        │
        ▼
Amazon S3 (Raw Layer)
        │
        ▼
Python Transform (ETL)
        │
        ▼
Amazon S3 (Curated Layer)
        │
        ▼
SQL Server Data Warehouse
(Star Schema)
        │
        ▼
SQL Views
        │
        ▼
Power BI Dashboard
```

---

 SQL Views

- Transaction Overview
- Customer Spending Analysis
- Top Spending Categories
- Monthly Transaction Trend
- Customer KPIs

---

 Technologies

- SQL Server
- SQL
- Python
- Amazon S3
- Power BI
- ETL
- Star Schema

---

 Future Cloud Migration

The ETL pipeline can be migrated to AWS Glue, and the SQL Server Data Warehouse can be replaced with Amazon Redshift in a production cloud environment.


---

 Dashboard Pages

- Transaction Overview

<img width="1162" height="656" alt="Executive Overview" src="https://github.com/user-attachments/assets/1d8b4616-4e89-41a4-ba08-2fc746b66341" />

- Customer Analysis
  <img width="1162" height="656" alt="Customer Analysis" src="https://github.com/user-attachments/assets/a7de8aa8-84c6-4265-a408-85c243bc21e4" />

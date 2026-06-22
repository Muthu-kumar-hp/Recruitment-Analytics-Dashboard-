# Recruitment Analytics Dashboard using Oracle SQL, Python & Power BI

## Project Overview

The Recruitment Analytics Dashboard is a Business Intelligence project developed using Oracle SQL, Python, and Microsoft Power BI. The project analyzes candidate resume data and provides interactive visualizations to support recruitment and hiring decisions.

The system processes candidate information, stores it in an Oracle database, and generates analytical dashboards through Power BI.

---

## Features

* Oracle SQL Database Integration
* Python-Based Data Processing
* Interactive Power BI Dashboard
* Recruitment Data Analysis
* Candidate Match Score Evaluation
* Category-wise Candidate Distribution
* Dynamic Filtering using Slicers
* KPI-Based Recruitment Insights

---

## Technologies Used

| Technology           | Purpose                 |
| -------------------- | ----------------------- |
| Python               | Data Processing         |
| Pandas               | Data Manipulation       |
| Oracle Database 23ai | Data Storage            |
| Oracle SQL Developer | Database Management     |
| SQLAlchemy           | Database Connectivity   |
| Power BI Desktop     | Dashboard Visualization |

---

## Dataset Information

The dataset contains candidate resume information categorized into multiple job domains.

### Key Fields

| Field Name  | Description          |
| ----------- | -------------------- |
| ID          | Candidate Identifier |
| CATEGORY    | Job Category         |
| MATCH_SCORE | Resume Match Score   |

### Dataset Statistics

* Total Records: 7452
* Multiple Job Categories
* Recruitment Match Score Analysis

---

## System Architecture

Resume Dataset

↓
Python Data Cleaning & Processing

↓
Oracle SQL Database

↓
Power BI Connection

↓
Interactive Dashboard

↓
Recruitment Insights

---

## Oracle Database Setup

### Create Oracle Connection

```sql
CONNECT SYSTEM/password@freepdb1;
```

### Verify Data

```sql
SELECT COUNT(*)
FROM RESUMES_FINAL;
```

Expected Output:

```text
7452
```

---

## Python Database Connection

```python
import oracledb

conn = oracledb.connect(
    user="SYSTEM",
    password="password",
    host="localhost",
    port=1522,
    service_name="freepdb1"
)

print("Connected Successfully")
```

---

## Power BI Connection

### Steps

1. Open Power BI Desktop.
2. Select Get Data → Oracle Database.
3. Enter:

```text
localhost:1522/freepdb1
```

4. Use Database Authentication.
5. Login using Oracle credentials.
6. Execute:

```sql
SELECT *
FROM SYSTEM.RESUMES_FINAL
```

7. Load data into Power BI.

---

## Dashboard KPIs

### Total Candidates

```DAX
Total Candidates =
COUNTROWS(RESUMES_FINAL)
```

### Average Match Score

```DAX
Average Match Score =
AVERAGE(RESUMES_FINAL[MATCH_SCORE])
```

### Maximum Match Score

```DAX
Maximum Match Score =
MAX(RESUMES_FINAL[MATCH_SCORE])
```

### Total Categories

```DAX
Total Categories =
DISTINCTCOUNT(RESUMES_FINAL[CATEGORY])
```

---

## Dashboard Visualizations

### KPI Cards

* Total Candidates
* Average Match Score
* Maximum Match Score
* Total Categories

### Charts

* Bar Chart
* Column Chart
* Treemap
* Donut Chart
* Funnel Chart
* Matrix Heat Map
* Gauge Chart
* Decomposition Tree

### Slicers

* Category Filter
* Match Score Filter
* Score Band Filter

---

## Key Insights

* Candidate distribution across categories.
* Recruitment trend analysis.
* Match score evaluation.
* Category-wise hiring insights.
* Interactive filtering and reporting.

---

## Project Outcomes

* Successfully integrated Oracle SQL with Power BI.
* Analyzed 7452 candidate records.
* Created a professional recruitment dashboard.
* Improved recruitment data visualization.
* Enabled data-driven hiring decisions.

---

## Future Enhancements

* AI-Based Resume Screening
* Machine Learning Candidate Ranking
* Real-Time Recruitment Monitoring
* Automated Interview Recommendations
* Advanced HR Analytics

---

## Author

**Muthukumar S**

B.Tech Artificial Intelligence and Data Science

Dhirajlal Gandhi College of Technology

---

## License

This project is developed for educational and academic purposes.

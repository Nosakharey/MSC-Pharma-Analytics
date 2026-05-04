# 💊 MSC Pharma Sales Analytics

--

## Problem Description

Pharmaceutical companies make critical stock, supply chain and distribution discussions based on sales trend, yet many rely on gut feelings rather than data. This project builds an end-to-end analytical pipeline that uses 6 years of real pharmacy sales data to uncover actionable insights for a pharmaceutical e-commerce business.

**Business questions answered:**

- 📈 Which year had the highest total drug sales?
- 💊 Which drug category dominates sales?
- 📅 Which months are peak sales periods?
- 📆 Which day of the week drives the most sales?
- 🔄 What are the year-on-year sales trends?

---

## Architecture

Kaggle Dataset (salesdaily.csv)
↓
Microsoft Excel          ← Data Cleaning & Transformation
↓
PostgreSQL (pgAdmin)     ← Database Storage
↓
VS Code + SQLTools       ← SQL Analysis & Querying
↓
Power BI Desktop         ← Interactive Dashboard

---

## Tools

| Tool | Purpose |
|------|---------|
| Microsoft Excel | Data cleaning, transformation, PivotTables |
| PostgreSQL | Relational database storage |
| pgAdmin 4 | Database management and CSV import |
| VS Code + SQLTools | SQL querying and analysis |
| Power BI Desktop | Interactive KPI dashboard |
| Git + GitHub | Version control |


---

## Dataset

6 years of daily pharmaceutical sales data (2014-2019) from a pharmacy point-of-sale system containing **2,106 daily records** across **8 drug categories**:

| Code | Drug Category |
|------|--------------|
| M01AB | Anti-inflammatory — Diclofenac type |
| M01AE | Anti-inflammatory — Ibuprofen type |
| N02BA | Pain relief — Aspirin type |
| N02BE | Pain relief — Paracetamol type |
| N05B | Anxiety drugs |
| N05C | Sleeping drugs |
| R03 | Respiratory/Asthma drugs |
| R06 | Allergy drugs |

---

## Project Structure
MSC-Pharma-Analytics/
│
├── Project_1_Excel_PowerBI/
│   ├── MSC_Pharma_Sales_Project.xlsx   ← Cleaned data + PivotTables
│   └── MSC_Pharma_Dashboard.pbix       ← Power BI dashboard
│
└── Project_2_SQL_PostgreSQL/
├── pharma_analysis_queries.sql     ← All SQL analysis queries
├── sales_by_year.csv               ← Query 1 results
├── sales_by_drug_category.csv      ← Query 2 results
├── sales_by_month.csv              ← Query 3 results
└── sales_by_day.csv                ← Query 4 results

---

## Key Insights

### 1. Paracetamol dominates sales
pain relief paracetamol accounts for **49% of all units sold** -
nearly half of total pharmacy revenue across 6 years.

### 2. 2016 was the best performing year
Total sales peaked at **25,234 units** in 2016 before dipping 
in 2017 and recovering 2018.

### 3. Strong seasonal pattern
Sales peaked in **January (13,970 units)** and **October (12,051 units)**
driven by cold and flu season.  Summer months (June-July) are consistently
the lowest sales period.

### 4. Weekends drive the most sales
**Saturdays average 65.67 units per day**  - the highest of any day.
Thursday are the quietest at 57.18 units average.

---

## SQL Queries

### Total sales by year
```sql
SELECT 
    year,
    ROUND(SUM(total_daily_sales)::numeric, 2) AS total_sales
FROM pharma_sales
GROUP BY year
ORDER BY year;
```

### Best selling drug category
```sql
SELECT
    ROUND(SUM(pain_relief_paracetamol)::numeric, 2) AS paracetamol,
    ROUND(SUM(anxiety_drugs)::numeric, 2) AS anxiety,
    ROUND(SUM(respiratory_drugs)::numeric, 2) AS respiratory,
    ROUND(SUM(anti_inflammatory_diclofenac)::numeric, 2) AS diclofenac
FROM pharma_sales;
```

### Monthly sales trend
```sql
SELECT
    month_number,
    ROUND(SUM(total_daily_sales)::numeric, 2) AS monthly_sales
FROM pharma_sales
GROUP BY month_number
ORDER BY month_number;
```

### Best day of the week
```sql
SELECT
    day_of_week,
    ROUND(AVG(total_daily_sales)::numeric, 2) AS avg_daily_sales
FROM pharma_sales
GROUP BY day_of_week
ORDER BY avg_daily_sales DESC;
```

---

## How to run

## perequisites
- Microsoft Excel
- PostgreSQL + pgAdmin 4
- VS code + SQLTools extension
- Power BI Desktop

### 1. Clone the repository
```bash
git clone https://github.com/Nosakharey/MSC-Pharma-Analytics.git
cd MSC-Pharma-Analytics
```

### 2. Set up the database

```sql
-- Create database in pgAdmin
CREATE DATABASE msc_pharma;

-- Create table
CREATE TABLE pharma_sales (
    date DATE,
    anti_inflammatory_diclofenac NUMERIC,
    anti_inflammatory_ibuprofen NUMERIC,
    pain_relief_aspirin NUMERIC,
    pain_relief_paracetamol NUMERIC,
    anxiety_drugs NUMERIC,
    sleeping_drugs NUMERIC,
    respiratory_drugs NUMERIC,
    allergy_drugs NUMERIC,
    year INTEGER,
    month_number INTEGER,
    hour INTEGER,
    day_of_week VARCHAR(20),
    total_daily_sales NUMERIC
);
```

### 3. Import data
Import `salesdaily.csv` using pgAdmin Import/Export tool.

### 4. Run SQL queries
Open `pharma_analysis_queries.sql` in VS Code and run with **Ctrl + E**.

### 5. Open dashboard
Open `MSC_Pharma_Dashboard.pbix` in Power BI Desktop.

---

## About
End-to-end pharmaceutical sales analytics pipeline built using Excel, 
PostgreSQL, SQL and Power BI to generate actionable business insights 
from 6 years of daily sales data.

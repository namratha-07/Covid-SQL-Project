# 🦠 COVID-19 Data Exploration using SQL

## 📌 Project Overview

This project focuses on exploring global COVID-19 data using SQL to understand infection trends, death rates, and vaccination progress across countries and continents.

The main objective of this project is to demonstrate practical SQL skills such as:

- Filtering and aggregations  
- Joins between datasets  
- Window functions  
- CTEs  
- Temporary tables  
- Real-world analytical queries  

This project is created as a **portfolio project for a Data Analyst role**.

---

## 🗂️ Dataset Used

Two tables are used in this project:

- **Covid_Deaths**
- **Covid_Vaccinations**

Database name:

-**PortfolioProject**


Important columns used:

- location  
- continent  
- date  
- date_converted  
- total_cases  
- new_cases  
- total_deaths  
- new_deaths  
- population  
- new_vaccinations  

---

## 🛠️ Tools & Technologies

- Microsoft SQL Server  
- T-SQL  

---

## 🎯 Key Analysis Performed

### 1. COVID impact by country
- Total cases vs total deaths
- Death percentage by country
- Infection percentage compared to population

### 2. Countries with highest impact
- Countries with highest infection rate
- Countries with highest total deaths

### 3. Continent-level analysis
- Total death count by continent

### 4. Global trend analysis
- Daily global new cases and new deaths
- Daily global death percentage

### 5. Vaccination analysis
- Population vs new vaccinations
- Rolling total of vaccinations using window functions
- Percentage of population vaccinated

---

## 🧠 SQL Concepts Demonstrated

- `GROUP BY` and aggregate functions  
- `JOIN` between multiple tables  
- Window functions  
  (`SUM() OVER(PARTITION BY … ORDER BY …)`)  
- Common Table Expressions (CTEs)  
- Temporary tables  
- Data type conversion using `TRY_CONVERT`  
- Filtering using `WHERE`  

---

## 🧾 Main Questions Answered

This project answers questions such as:

- What percentage of confirmed cases resulted in death for a country?
- What percentage of the population was infected?
- Which countries had the highest infection rates?
- Which continents recorded the highest deaths?
- How did vaccinations progress over time for each country?

---

## 🔁 Data Preparation

The original date column was converted into a proper date format using:

```sql
UPDATE PortfolioProject..Covid_Deaths
SET date_converted = TRY_CONVERT(date, [date], 105);

UPDATE PortfolioProject..Covid_Vaccinations
SET date_converted = TRY_CONVERT(date, [date], 105);
```

## 📊 Rolling Vaccination Calculation

```sql
SUM(vac.new_vaccinations)
OVER (
    PARTITION BY dea.location
    ORDER BY dea.location, dea.date_converted
)
```
---

## 🧪 Advanced Features Used

- CTE for vaccination vs population analysis
- Temporary table to store rolling vaccination results
- Calculation of vaccination percentage from the rolling totals

---

## 📁 Files in this Repository
- COVID Portfolio Project.sql
→ Contains all SQL queries used for data exploration and analysis.

# Student Performance Analytics & Anomaly Detection Engine 📊

## 🚀 Project Overview
This project is a full-cycle **Data Engineering & Analytics** solution designed to evaluate academic performance and resource efficiency. Unlike standard grade-tracking systems, this engine focuses on **"Efficiency Anomalies"**—specifically identifying students who invest high input effort (study hours) but yield low academic output.

The system features a normalized database architecture, automated Python-based data validation, and complex SQL logic for segmentation.

## 🔑 Key Technical Features

### 1. Robust Data Pipeline
* **Automated Validation:** A custom Python script (`data_validation.py`) utilizes **Pandas** to perform pre-ingestion checks. It detects `NULL` values, empty strings, and hidden whitespace anomalies to ensure 100% data integrity before SQL import.
* **Normalization:** Raw data was restructured into separate entity and fact tables, isolating student demographic data (Students) from performance metrics (Marks) to reduce redundancy and support efficient analytical querying.

### 2. Advanced SQL Analysis
* **Anomaly Detection:** Utilized **CTEs (Common Table Expressions)** to isolate the "High Effort / Low Yield" quadrant of the population.
* **Performance Clustering:** Implemented `CASE` logic to automatically segment students into grade bands (A-E) based on aggregate scores.
* **Set Operations:** Used `UNION ALL` to calculate failure rates across 7 distinct subjects simultaneously.

## 📂 Repository Structure

| File | Description |
| :--- | :--- |
| **`schema.sql`** | DDL scripts defining the normalized database structure with strict constraints (Primary/Foreign Keys). |
| **`analysis_queries.sql`** | The core analytical engine containing 9 queries for aggregation, anomaly detection, and reporting. |
| **`data_validation.py`** | Python script for pre-ingestion Data Quality Assurance (QA). |
| **`student.csv`** | Normalized dataset containing student demographics and effort metrics. |
| **`marks.csv`** | Normalized dataset containing subject-wise academic scores. |

## 🧠 Analytical Insights
Running the engine on the sample dataset of **2000 students** revealed:
* **Class Average Effort:** ~17.7 hours/week.
* **Critical Findings:** Identified **57 Students** who fit the "High Effort / Low Yield" profile.
* **Strategic Value:** These data points pinpoint specific candidates requiring academic intervention or method optimization, rather than just generic tutoring.

## 🛠️ Tech Stack
* **Database:** Microsoft SQL Server (T-SQL)
* **Scripting:** Python 3.x (Pandas, NumPy)
* **Concepts:** Relational Modeling, Data Cleaning, CTEs, Window Functions.

---

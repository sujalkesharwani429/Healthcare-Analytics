<div align="center">

# 🏥 Healthcare Data Analytics

**End-to-end analytics on synthetic healthcare records using Python, SQL Server and Power BI**

![Python](https://img.shields.io/badge/Python-pandas-3776AB?logo=python&logoColor=white)
![SQL Server](https://img.shields.io/badge/SQL%20Server-T--SQL-CC2927)
![Power BI](https://img.shields.io/badge/Power%20BI-Dashboard-F2C811)
![License](https://img.shields.io/badge/License-MIT-green)

[Dashboards](#-power-bi-dashboards) • [Documents](#-project-documents) • [Setup](#-getting-started) • [Structure](#-repository-structure)

</div>

---

## 📌 Overview

This project turns raw healthcare data into a validated SQL Server database and a four-page Power BI report. It covers patient demographics, encounter utilization, conditions, medications, clinical observations and encounter costs.

> **Note:** The data is synthetic ([Synthea](https://synthea.mitre.org/)) and contains no real patient records.

## 📈 Key Figures

| Metric | Value |
|---|---|
| Patients | 12,352 |
| Encounters | 321,528 |
| Largest encounter class | Wellness (48.59%) |
| Total claim cost | 41.38M |
| Total payer coverage | 20.47M (49.46%) |

## 🔄 Workflow

```mermaid
flowchart LR
    A[Raw CSVs] --> B[Python: EDA and cleaning]
    B --> C[SQL Server: load and validate]
    C --> D[Analytical views]
    D --> E[Power BI report]
```

## 📊 Power BI Dashboards

### 1. Patient Demographics
Gender and age-group distribution. Adults are the largest group (49.58%).

![Patient Demographics](Power%20BI%20Dashboard/01_Patient_Demographics.png)

### 2. Encounter Utilization
Visits by encounter class, gender and year.

![Encounter Utilization](Power%20BI%20Dashboard/02_Encounter_Utilization.png)

### 3. Conditions & Clinical Insights
Recorded conditions and clinical observations.

![Clinical Insights](Power%20BI%20Dashboard/03_Clinical_Insights.png)

### 4. Healthcare Cost Analysis
Claim cost and payer coverage by encounter class.

![Healthcare Cost Analysis](Power%20BI%20Dashboard/04_Healthcare_Cost_Analysis.png)

## 📑 Project Documents

| Document | What it covers |
|---|---|
| [Data Cleaning Plan](Documentations/Healthcare_Data_Cleaning_Plan.pdf) | Preliminary audit and cleaning rules |
| [Cleaning & Validation Report](Documentations/Healthcare_Data_Cleaning_Validation_Report.docx) | Cleaning decisions and results |
| [SQL Roadmap](Documentations/Healthcare_SQL_Roadmap.pdf) | Plan from CSV files to reporting |
| [Data Quality Audit](Documentations/Healthcare_SQL_Data_Quality_Audit_Final.pdf) | Row counts, keys, NULLs and integrity checks |
| [SQL Analysis & Insights](Documentations/Healthcare_SQL_Analysis_Insights_Report.pdf) | Query results and business insights |
| [Dashboard Blueprint](Documentations/Healthcare_PowerBI_Dashboard_Blueprint.pdf) | Page-by-page Power BI plan |

### Entity Relationship Diagram

![ERD](Documentations/healthcare_analytics_erd.png)

## 🗄️ SQL Scripts

| Order | Script | Purpose |
|---|---|---|
| 1 | [Database Initialization](SQL%20Analysis/01_Database_Initialization.sql) | Create the database |
| 2 | [Table Schema](SQL%20Analysis/02_Table_Schema.sql) | Create the five tables |
| 3 | [Data Load](SQL%20Analysis/03_Data_Load.sql) | Bulk insert cleaned CSVs |
| 4 | [Data Validation](SQL%20Analysis/04_Data_Validation.sql) | Data quality checks |
| 5 | [Data Modeling](SQL%20Analysis/05_Data_Modeling.sql) | Relationship checks |
| 6 | [Analytics Queries](SQL%20Analysis/06_Analytics_Queries.sql) | Business analysis |
| 7 | [Analytics Views](SQL%20Analysis/07_Analytics_Views.sql) | Views for Power BI |

## 🚀 Getting Started

**Requirements:** Python 3 with pandas, Microsoft SQL Server, SSMS and Power BI Desktop.

1. Clone the repository.
   ```bash
   git clone https://github.com/sujalkesharwani429/Healthcare-Analytics.git
   ```
2. Unzip the files in [`Datasets/`](Datasets).
3. Run [`Data Cleaning.py`](Python%20Analysis/Data%20Cleaning.py) after setting `DATASET_DIR` to your CSV folder. Cleaned-file exports may need to be uncommented.
4. Update the CSV paths in `03_Data_Load.sql`.
5. Run the SQL scripts in order, 1 to 7.
6. Connect Power BI to the `vw_*` views.

## 📁 Repository Structure

```
Healthcare-Analytics/
├── Datasets/              # Zipped CSVs: patients, encounters, conditions,
│                          # medications, observations
├── Documentations/        # Reports, plans and ERD
├── Power BI Dashboard/    # Four dashboard page exports
├── Python Analysis/       # Data cleaning and exploratory analysis
├── SQL Analysis/          # Scripts 01–07
├── LICENSE
└── README.md
```

## 👨‍💻 Author

Sujal Kesharwani
Aspiring Data Analyst
GitHub: (@sujalkesharwani429)
Project: Healthcare Analytics
Linkdin: (https://www.linkedin.com/in/sujal-kesharwani21)

## 📄 License

Released under the [MIT License](LICENSE)

If you find this project useful or interesting, consider giving the repository a ⭐
Built as a hands-on data analytics portfolio project.

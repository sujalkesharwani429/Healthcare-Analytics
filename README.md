
🏥 Healthcare Data Analytics
End-to-End Healthcare Analytics | Python · SQL Server · Power BI
Turning synthetic healthcare records into structured, validated, and actionable insights.
� � � �

📌 Project Overview
This project is an end-to-end healthcare data analytics solution built around five interconnected synthetic healthcare datasets: Patients, Encounters, Conditions, Medications, and Observations.
The workflow begins with exploratory data analysis (EDA) and data cleaning in Python, moves into relational database development and data-quality validation in Microsoft SQL Server, and concludes with analytical SQL views and a four-page Power BI dashboard.
The goal is to understand patient demographics, healthcare utilization, recorded clinical conditions, medication patterns, clinical observations, and encounter-related costs.
Data privacy: The project uses synthetic healthcare data. It does not contain real patient medical records. Findings describe this dataset only and should not be interpreted as population-level or clinical conclusions.
📊 Dashboard at a Glance
The Power BI report is presented across four pages. Select any preview to view the full-size image.
1. Patient Demographics
�
What it covers
Total patient count and gender distribution.
Patient distribution across adult, senior-citizen, and children age groups.
Age-group share and summary.
2. Encounter Utilization
�
What it covers
Encounter volume and utilization patterns.
Encounter-class distribution.
Comparison across demographic groups and time periods.
3. Conditions & Clinical Insights
�
What it covers
Frequently recorded medical conditions.
Medication-related patterns.
Clinical observation summaries.
4. Healthcare Cost Analysis
�
What it covers
Total claim cost and payer coverage.
Cost and coverage comparisons across encounter classes.
Healthcare cost distribution and related KPIs.
🔎 Key Dataset Findings
The following figures are reported in the project's SQL Analysis & Business Insights report and dashboard materials.
Metric
Reported result
Patients
12,352
Encounters
321,528
Female patients
6,253
Male patients
6,099
Wellness share of encounters
48.59%
Senior-citizen share in the age-group encounter analysis
63.18%
Most frequently recorded condition by distinct patients
Suspected COVID-19 — 9,106 patients
Wellness encounter-class claim cost
20,177,246.04
Aggregate payer coverage
Approximately 49.46%
These values are dataset-specific. See the linked reports for scope, validation notes, and interpretation.
🧰 Tools & Technologies
Tool
How it is used
Python
Exploratory analysis and data cleaning
Pandas
Data manipulation and preprocessing
Jupyter Notebook
Interactive analysis
Microsoft SQL Server
Relational database and data storage
SQL
Schema creation, validation, joins, analysis, and views
Power BI
Interactive dashboard and data visualization
Git & GitHub
Version control and project documentation
🗂️ Dataset Overview
Dataset
Analytical role
patients
Patient demographics and patient-level attributes
encounters
Healthcare visits, encounter classes, dates, and costs
conditions
Medical conditions associated with patients and encounters
medications
Medication and prescription records
observations
Clinical observations and measurements
🔄 Project Workflow
Synthetic Healthcare Datasets
           │
           ▼
Python — EDA & Data Cleaning
           │
           ▼
SQL Server — Database & Table Design
           │
           ▼
Data Loading & Quality Validation
           │
           ▼
SQL — Analytical Queries & Views
           │
           ▼
Power BI — Four-page Dashboard
           │
           ▼
Healthcare Insights & Reporting
1. Data exploration and cleaning — Python
Inspected dataset dimensions, columns, data types, and distributions.
Investigated missing values, duplicate records, and unusual values.
Applied justified cleaning and datatype conversions.
Preserved missing or unusual values when the available evidence did not justify changing them.
2. Database development — SQL Server
Initialized the Healthcare_Analytics database.
Created tables and defined the relational structure.
Loaded the prepared datasets.
Modelled relationships between patients, encounters, conditions, medications, and observations.
3. Data-quality validation — SQL
Checked row counts, key uniqueness, duplicates, and selected NULL values.
Reviewed date consistency and selected cost calculations.
Examined relationships between the healthcare tables.
Documented unresolved or inconclusive checks rather than presenting them as verified results.
4. SQL analysis
Developed analytical queries and reusable SQL views.
Analyzed patient demographics and encounter utilization.
Investigated conditions, medications, and observations.
Examined encounter costs and payer coverage.
5. Power BI reporting
Built a four-page report using the project's analytical outputs.
Organized the report into demographics, encounter utilization, clinical insights, and cost analysis.
Used KPI cards, charts, and summary tables to communicate the findings.
🧱 Data Model
The repository includes an Entity Relationship Diagram (ERD) showing the healthcare data model.
�
📚 Project Documentation
The Documentations folder contains the planning, implementation, and validation material behind the project.
Document
Purpose
Data Cleaning Plan
Preliminary dataset audit, cleaning principles, and planned actions
Data Cleaning & Validation Report
Dataset-wise cleaning decisions and recorded validation outcomes
SQL Roadmap
SQL execution plan from data loading to analysis
SQL Data Quality Audit
SQL validation checks and recorded results
SQL Analysis & Business Insights
Analytical results and key dataset findings
Power BI Dashboard Blueprint
Four-page dashboard plan, visuals, and SQL-view mapping
📁 Repository Structure
Healthcare-Analytics/
│
├── Datasets/
│   ├── conditions.csv.zip
│   ├── encounters.csv.zip
│   ├── medications.csv.zip
│   ├── observations.csv.zip
│   └── patients.csv.zip
│
├── Documentations/
│   ├── Healthcare_Data_Cleaning_Plan.pdf
│   ├── Healthcare_Data_Cleaning_Validation_Report.docx
│   ├── Healthcare_PowerBI_Dashboard_Blueprint.pdf
│   ├── Healthcare_SQL_Analysis_Insights_Report.pdf
│   ├── Healthcare_SQL_Data_Quality_Audit_Final.pdf
│   ├── Healthcare_SQL_Roadmap.pdf
│   └── healthcare_analytics_erd.png
│
├── Power BI Dashboard/
│   ├── 01_Patient_Demographics.png
│   ├── 02_Encounter_Utilization.png
│   ├── 03_Clinical_Insights.png
│   └── 04_Healthcare_Cost_Analysis.png
│
├── Python Analysis/
│   ├── Data Cleaning.py
│   └── File Analysis
│
├── SQL Analysis/
│   ├── 01_Database_Initialization.sql
│   ├── 02_Table_Schema.sql
│   ├── 03_Data_Load.sql
│   ├── 04_Data_Validation.sql
│   ├── 05_Data_Modeling.sql
│   ├── 06_Analytics_Queries.sql
│   └── 07_Analytics_Views.sql
│
├── LICENSE
└── README.md
💡 Skills Demonstrated
Technical: Python, Pandas, SQL, Microsoft SQL Server, Power BI, EDA, data cleaning, data validation, relational data modelling, analytical SQL, data visualization, Git, and GitHub.
Analytical: Data-quality investigation, interpreting healthcare datasets, KPI development, trend analysis, documenting assumptions, and communicating findings.
🚀 Future Improvements
Add reproducible instructions for running the Python and SQL workflow.
Include the Power BI project file if it is available for sharing.
Add documented refresh and validation steps for dashboard metrics.
Extend the analysis with additional, clearly validated healthcare KPIs.
Add automated data-quality checks to the pipeline.
👨‍💻 Author
Sujal Kesharwani
Aspiring Data Analyst
GitHub: @sujalkesharwani429
Project: Healthcare Analytics
Linkdin: https://www.linkedin.com/in/sujal-kesharwani21

If you find this project useful or interesting, consider giving the repository a ⭐
Built as a hands-on data analytics portfolio project.

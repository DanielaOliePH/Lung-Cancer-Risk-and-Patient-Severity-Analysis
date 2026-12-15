Lung Cancer Risk & Patient Severity Analysis

An End-to-End Healthcare Data Analytics Project

1. Project Overview

This project focuses on analysing lung cancer patient data to explore the relationship between demographic characteristics, lifestyle factors, environmental exposures, clinical symptoms and patient severity levels.

The project demonstrates an end-to-end healthcare data analytics workflow, from data cleaning and preparation to SQL-based analysis and interactive dashboard development.

The analysis was conducted using Microsoft Excel, PostgreSQL and Microsoft Power BI to identify patterns in patient severity and generate insights that may support healthcare assessment, public health planning and preventive health strategies.

2. Project Objectives

The main objectives of this project were to:

* Examine the distribution of patients across Low, Medium and High severity categories.
* Analyse patient severity across different age groups and genders.
* Investigate lifestyle and environmental risk-factor scores.
* Examine clinical symptom patterns across severity categories.
* Identify prominent risk-factor scores among High-severity patients.
* Develop an interactive Power BI dashboard to communicate findings.
* Translate analytical findings into practical healthcare and public health recommendations.

3. Tools and Technologies

Tool	Purpose
Microsoft Excel	Data inspection, cleaning and preparation
PostgreSQL	Database management and SQL analysis
pgAdmin	Executing and managing SQL queries
Microsoft Power BI	Data modelling, DAX measures and dashboard development
GitHub	Project documentation and version-controlled portfolio presentation

4. Dataset Description

The dataset contains 1,000 patient records and includes demographic, lifestyle, environmental and clinical variables.

Demographic Variables

* Patient ID
* Age
* Gender
* Age Group

Lifestyle and Environmental Factors

* Air Pollution
* Alcohol Use
* Dust Allergy
* Occupational Hazards
* Genetic Risk
* Chronic Lung Disease
* Balanced Diet
* Obesity
* Smoking
* Passive Smoking

Clinical Symptoms

* Chest Pain
* Coughing of Blood
* Fatigue
* Weight Loss
* Shortness of Breath
* Wheezing
* Swallowing Difficulty
* Clubbing of Fingernails
* Frequent Cold
* Dry Cough
* Snoring

Outcome Variable

* Level (Low, Medium and High)

5. Data Cleaning and Preparation

Microsoft Excel was used to inspect and prepare the dataset before analysis.

The preparation process included:

* Reviewing the dataset structure and column headings.
* Identifying missing values.
* Removing redundant columns.
* Standardising column names.
* Correcting data formats and data types.
* Preparing age-group categories.
* Reviewing the cleaned dataset before exporting it for database analysis.

The cleaned dataset was subsequently imported into PostgreSQL.

6. SQL Analysis

PostgreSQL was used to perform analytical queries addressing the following questions:

1. How many patients are represented in the dataset?
2. What is the distribution of Low, Medium and High severity?
3. How does patient severity vary across age groups?
4. How does severity distribution differ by gender?
5. How do average lifestyle and environmental risk-factor scores compare across severity categories?
6. Which clinical symptoms have the highest average scores among High-severity patients?
7. How do active and passive smoking exposure profiles compare across severity categories?
8. How do genetic risk and chronic lung disease scores vary across severity levels?

SQL techniques included:

* Aggregate functions
* GROUP BY and ORDER BY
* CASE statements
* Common Table Expressions (CTEs)
* UNION ALL
* Window functions
* Ranking functions

7. Power BI Dashboard

Microsoft Power BI was used to develop an interactive dashboard presenting the major findings.

Key Performance Indicators (KPIs)

The dashboard includes:

* Total Patients
* High Severity Patients
* High Severity Percentage
* Average Patient Age

Dashboard Visualisations

The dashboard contains:

1. Severity Level Distribution – Donut Chart.
2. Severity Distribution Across Age Groups – Clustered Column Chart.
3. Severity Distribution by Gender – Clustered Column Chart.
4. Clinical Symptom Escalation by Severity Level – Matrix/Heatmap.
5. Top Risk Drivers in High-Severity Cases – Clustered Bar Chart.

Interactive slicers were included to allow filtering by gender, age group and severity level.

Dashboard Screenshots

Power BI Dashboard – Screenshot 1

Power BI Dashboard – Screenshot 2

Insights and Recommendations – Screenshot 1

Insights and Recommendations – Screenshot 2

8. Key Findings

The analysis produced the following findings:

1. Severity Distribution

Out of 1,000 patients:

* High Severity: 365 (36.5%)
* Medium Severity: 332 (33.2%)
* Low Severity: 303 (30.3%)

High severity represented the largest category in the dataset.

2. Gender Distribution

The analysis examined differences in severity distribution between male and female patients to identify demographic patterns within the dataset.

3. Age Group Distribution

The analysis compared patient severity across different age groups, highlighting variations in the distribution of severity categories.

4. Clinical Symptom Patterns

Average clinical symptom scores were compared across Low, Medium and High severity categories to examine differences in symptom patterns.

9. Recommendations
Based on the analytical findings, the following recommendations are proposed:

1. Strengthen Early Detection: Healthcare facilities should strengthen appropriate clinical assessment and referral processes for individuals presenting with concerning respiratory symptoms and relevant exposure histories.
2. Expand Lung Health Awareness: Public health authorities should intensify education on smoking prevention, passive smoking, occupational exposure and environmental pollution.
3. Improve Patient Monitoring: Healthcare facilities should encourage consistent documentation of patient symptoms, demographic characteristics and exposure histories to support clinical assessment and follow-up.

10. Project Limitations
* The analysis is based on the available dataset and its recorded variables.
* The findings describe patterns and associations rather than establishing causation.
* Average risk-factor and symptom scores depend on the original dataset’s scoring system.
* The analysis should not be interpreted as a clinical diagnostic tool.
* Further research using representative clinical data would be necessary to validate the observed patterns.

11. Project Deliverables

The repository contains the following project components:

* Cleaned Excel workbook.
* Cleaned CSV dataset.
* PostgreSQL SQL analysis script.
* Power BI interactive dashboard (.pbix).
* Dashboard PDF export.
* Dashboard screenshots.
* Project documentation.

12. Conclusion
This project demonstrates the application of data analytics techniques to healthcare data, combining data preparation, database querying, analytical interpretation and interactive visualisation.
Through Excel, PostgreSQL and Power BI, the project explored patient severity patterns, demographic characteristics, clinical symptoms and lifestyle and environmental risk factors.

The project strengthened my practical skills in healthcare data analysis and demonstrated how structured data analysis can contribute to evidence-informed healthcare planning and public health decision-making.

Author: Daniella Olie
Field: Public Health | Healthcare Data Analytics
Tools: Excel | PostgreSQL | pgAdmin | Power BI
Project Category: Healthcare Data Analytics

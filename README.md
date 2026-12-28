# Diabetic-readmission-analysis
SQL Server and Power BI analysis of 30-day readmissions in diabetic patients

## Overview
This project analyses hospital visits by diabetic patients to find out who is readmitted within 30 days of discharge. SQL Server is used to load, clean and explore the data, and Power BI is used to model the cleaned and present the findings in a four-page dashboard.
**Headline result:** 11.39% of the 99,343 cleaned visits (11,314 visits) ended in a readmission within 30 days.

## Business questions
1. How are visits split by readmission status?
2. Which age groups are readmitted most?
3. Does race make a difference?
4. Do longer hospital stays lead to more readmissions?
5. Do emergency admissions come back more than other admission types?
6. Does the discharge destination matter?
7. Do more prior inpatient visits mean more readmissions?
8. Does diabetic medication make a difference?
9. Does the A1C blood sugar result make a difference?

## Dataset
Diabetes 130-US Hospitals dataset: 101,766 hospital visits and 50 columns  (130 US hospitals, 1999 to 2008), plus a mapping file that explains the coded admission and discharge columns.

## Tools
- SQL Server Express and SQL Server Management Studio (T-SQL)
- Power BI Desktop (DAX)

## Workflow

### Stage 1: Load data
- Created the database and imported the CSV with the Import Flat File wizard (101,766 rows).
- Built three lookup tables from the mapping file: admission type (8 rows), discharge disposition (30) and admission source (25).


### Stage 2: Clean data
All cleaning was done on a copy (`diabetic_clean`), so the raw table is never changed.
- Replaced `?` with NULL in six columns.
- Dropped `weight` (about 97% missing).
- Converted 11 numeric columns from text to integers.
- Removed 2,423 visits that ended in death or hospice, because these patients cannot be readmitted (99,343 rows remain).
- Added a `readmitted_30` flag (1 = readmitted within 30 days).


### Stage 3: Explore data
Nine SQL queries, one for each business question, using GROUP BY, HAVING, window functions and JOINs to the lookup tables.

### Stage 4: Power BI dashboard
- Star schema: the clean table connects to the three lookup tables (many-to-one relationships).
- Three DAX measures: Total Visits, Readmitted 30 Days and Readmission Rate %.
- Four pages: Executive Summary, Patient Profile, Hospital Stay, and History and Treatment, each with cards, slicers and a      key insight note.
- Dashboard numbers were checked against the SQL results.

## Dashboard
![Executive_Summary](Executive_Summary.png)


![Patient_Profile](Patient_Profile.png)


![Hospital_Stay](Hospital_Stay.png)


![History_and_Treatment](History_and_Treatment.png)

## Key findings
- About 1 in 9 visits (11.39%) ends in a readmission within 30 days.
- Prior inpatient visits show the strongest pattern: the more earlier admissions, the higher the readmission rate.
- Readmission rates rise with longer hospital stays.
- Patients transferred to other care facilities are readmitted more often than patients discharged home.
- Patients with no A1C test were readmitted slightly more often (11.68%) than tested patients (9.77% to 10.15%).

These patterns describe the data and do not prove cause.

## Limitations
- Each row is a hospital visit, not a unique patient, so rates describe visits.
- Expired and hospice discharges were removed on purpose.
- The data covers 1999 to 2008.
- Rates for very small groups are unstable, so two charts only show groups with at least 100 visits.


## Repository structure

- 'sql/' - [View SQL_Analysis_Script](sql/Diabetic_Readmission_Analysis.sql)


- 'powerbi/ - [Power BI report](powerbi/DIABETES_READMISSION.pbix)
images/       dashboard screenshots
docs/         full project documentation
```


## How to reproduce
1. Create the database and import the CSV files.
2. Run the SQL scripts in numbered order.
3. Open the Power BI file and refresh.
````

**Step 2: save it**
1. Click **Commit changes...** (green button, top right).
2. Click **Commit changes** again in the box that opens.

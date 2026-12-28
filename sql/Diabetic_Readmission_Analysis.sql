-- Full project script.sql


-- Stage 1: Three lookup tables
-- 01_dim_admission_type.sql
USE DiabetesDB;
Select count(*) from dbo.diabetic_data;
USE DiabetesDB;
GO

CREATE TABLE dbo.dim_admission_type (
    admission_type_id INT NOT NULL PRIMARY KEY,
    description NVARCHAR(200) NOT NULL
);
GO

INSERT INTO dbo.dim_admission_type (admission_type_id, description) VALUES
    (1, N'Emergency'), (2, N'Urgent'), (3, N'Elective'), (4, N'Newborn'),
    (5, N'Not Available'), (6, N'NULL'), (7, N'Trauma Center'), (8, N'Not Mapped');
GO

SELECT * FROM dbo.dim_admission_type;


-- 02_dim_discharge_source.sql
USE DiabetesDB;
GO

CREATE TABLE dbo.dim_admission_source (
    admission_source_id INT NOT NULL PRIMARY KEY,
    description NVARCHAR(200) NOT NULL
);
GO

INSERT INTO dbo.dim_admission_source (admission_source_id, description) VALUES
    (1, N'Physician Referral'),
    (2, N'Clinic Referral'),
    (3, N'HMO Referral'),
    (4, N'Transfer from a hospital'),
    (5, N'Transfer from a Skilled Nursing Facility (SNF)'),
    (6, N'Transfer from another health care facility'),
    (7, N'Emergency Room'),
    (8, N'Court/Law Enforcement'),
    (9, N'Not Available'),
    (10, N'Transfer from critial access hospital'),
    (11, N'Normal Delivery'),
    (12, N'Premature Delivery'),
    (13, N'Sick Baby'),
    (14, N'Extramural Birth'),
    (15, N'Not Available'),
    (17, N'NULL'),
    (18, N'Transfer From Another Home Health Agency'),
    (19, N'Readmission to Same Home Health Agency'),
    (20, N'Not Mapped'),
    (21, N'Unknown/Invalid'),
    (22, N'Transfer from hospital inpt/same fac reslt in a sep claim'),
    (23, N'Born inside this hospital'),
    (24, N'Born outside this hospital'),
    (25, N'Transfer from Ambulatory Surgery Center'),
    (26, N'Transfer from Hospice');
GO

SELECT * FROM dbo.dim_admission_source;


-- 03_dim_admission_disposition.sql
USE DiabetesDB;
GO

CREATE TABLE dbo.dim_discharge_disposition (
    discharge_disposition_id INT NOT NULL PRIMARY KEY,
    description NVARCHAR(200) NOT NULL
);
GO

INSERT INTO dbo.dim_discharge_disposition (discharge_disposition_id, description) VALUES
    (1, N'Discharged to home'),
    (2, N'Discharged/transferred to another short term hospital'),
    (3, N'Discharged/transferred to SNF'),
    (4, N'Discharged/transferred to ICF'),
    (5, N'Discharged/transferred to another type of inpatient care institution'),
    (6, N'Discharged/transferred to home with home health service'),
    (7, N'Left AMA'),
    (8, N'Discharged/transferred to home under care of Home IV provider'),
    (9, N'Admitted as an inpatient to this hospital'),
    (10, N'Neonate discharged to another hospital for neonatal aftercare'),
    (11, N'Expired'),
    (12, N'Still patient or expected to return for outpatient services'),
    (13, N'Hospice / home'),
    (14, N'Hospice / medical facility'),
    (15, N'Discharged/transferred within this institution to Medicare approved swing bed'),
    (16, N'Discharged/transferred/referred another institution for outpatient services'),
    (17, N'Discharged/transferred/referred to this institution for outpatient services'),
    (18, N'NULL'),
    (19, N'Expired at home. Medicaid only, hospice.'),
    (20, N'Expired in a medical facility. Medicaid only, hospice.'),
    (21, N'Expired, place unknown. Medicaid only, hospice.'),
    (22, N'Discharged/transferred to another rehab fac including rehab units of a hospital .'),
    (23, N'Discharged/transferred to a long term care hospital.'),
    (24, N'Discharged/transferred to a nursing facility certified under Medicaid but not certified under Medicare.'),
    (25, N'Not Mapped'),
    (26, N'Unknown/Invalid'),
    (27, N'Discharged/transferred to a federal health care facility.'),
    (28, N'Discharged/transferred/referred to a psychiatric hospital of psychiatric distinct part unit of a hospital'),
    (29, N'Discharged/transferred to a Critical Access Hospital (CAH).'),
    (30, N'Discharged/transferred to another Type of Health Care Institution not Defined Elsewhere');
GO

SELECT * FROM dbo.dim_discharge_disposition;


-- 04_check_lookup_tables.sql
USE DiabetesDB;
GO

SELECT 'dim_admission_type' AS table_name, COUNT(*) AS row_count FROM dbo.dim_admission_type
UNION ALL SELECT 'dim_discharge_disposition', COUNT(*) FROM dbo.dim_discharge_disposition
UNION ALL SELECT 'dim_admission_source', COUNT(*) FROM dbo.dim_admission_source;



-- Stage 2: Check missing values

-- 1_Count missing values (? Marks)
USE DiabetesDB;
GO

SELECT
    SUM(CASE WHEN race = '?' THEN 1 ELSE 0 END) AS race_missing,
    SUM(CASE WHEN weight = '?' THEN 1 ELSE 0 END) AS weight_missing
FROM dbo.diabetic_data;

-- 2_Count missing values in other columns

USE DiabetesDB;
GO

SELECT
    SUM(CASE WHEN payer_code = '?' THEN 1 ELSE 0 END) AS payer_code_missing,
    SUM(CASE WHEN medical_specialty = '?' THEN 1 ELSE 0 END) AS specialty_missing,
    SUM(CASE WHEN diag_1 = '?' THEN 1 ELSE 0 END) AS diag_1_missing,
    SUM(CASE WHEN diag_2 = '?' THEN 1 ELSE 0 END) AS diag_2_missing,
    SUM(CASE WHEN diag_3 = '?' THEN 1 ELSE 0 END) AS diag_3_missing
FROM dbo.diabetic_data;


--3_Cleaning_create_clean_table.sql
use DiabetesDB;
GO

select * into dbo.diabetic_clean from dbo.diabetic_data;

--4_leaning_allow_nulls.sql

USE DiabetesDB;
GO

ALTER TABLE dbo.diabetic_clean ALTER COLUMN race NVARCHAR(50) NULL;
ALTER TABLE dbo.diabetic_clean ALTER COLUMN payer_code NVARCHAR(50) NULL;
ALTER TABLE dbo.diabetic_clean ALTER COLUMN medical_specialty NVARCHAR(50) NULL;
ALTER TABLE dbo.diabetic_clean ALTER COLUMN diag_1 NVARCHAR(50) NULL;
ALTER TABLE dbo.diabetic_clean ALTER COLUMN diag_2 NVARCHAR(50) NULL;
ALTER TABLE dbo.diabetic_clean ALTER COLUMN diag_3 NVARCHAR(50) NULL;


--5_cleaning_replace_missing.sql
USE DiabetesDB;
GO

UPDATE dbo.diabetic_clean SET race = NULL WHERE race = '?';
UPDATE dbo.diabetic_clean SET payer_code = NULL WHERE payer_code = '?';
UPDATE dbo.diabetic_clean SET medical_specialty = NULL WHERE medical_specialty = '?';
UPDATE dbo.diabetic_clean SET diag_1 = NULL WHERE diag_1 = '?';
UPDATE dbo.diabetic_clean SET diag_2 = NULL WHERE diag_2 = '?';
UPDATE dbo.diabetic_clean SET diag_3 = NULL WHERE diag_3 = '?';
GO

-- 6_cleaning_drop_weight.sql
use DiabetesDB;
GO

Alter table dbo.diabetic_clean drop column weight;
GO

Select count(*) as total_rows from dbo.diabetic_clean;


--7_ Cleaning_fix_nuber_columns.sql
USE DiabetesDB;
GO

ALTER TABLE dbo.diabetic_clean ALTER COLUMN admission_type_id INT NOT NULL;
ALTER TABLE dbo.diabetic_clean ALTER COLUMN discharge_disposition_id INT NOT NULL;
ALTER TABLE dbo.diabetic_clean ALTER COLUMN admission_source_id INT NOT NULL;
ALTER TABLE dbo.diabetic_clean ALTER COLUMN time_in_hospital INT NOT NULL;
ALTER TABLE dbo.diabetic_clean ALTER COLUMN num_lab_procedures INT NOT NULL;
ALTER TABLE dbo.diabetic_clean ALTER COLUMN num_procedures INT NOT NULL;
ALTER TABLE dbo.diabetic_clean ALTER COLUMN num_medications INT NOT NULL;
ALTER TABLE dbo.diabetic_clean ALTER COLUMN number_outpatient INT NOT NULL;
ALTER TABLE dbo.diabetic_clean ALTER COLUMN number_emergency INT NOT NULL;
ALTER TABLE dbo.diabetic_clean ALTER COLUMN number_inpatient INT NOT NULL;
ALTER TABLE dbo.diabetic_clean ALTER COLUMN number_diagnoses INT NOT NULL;
GO

SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'diabetic_clean'
  AND COLUMN_NAME IN ('admission_type_id','discharge_disposition_id','admission_source_id',
      'time_in_hospital','num_lab_procedures','num_procedures','num_medications',
      'number_outpatient','number_emergency','number_inpatient','number_diagnoses');


 --8_ Check_expired_hospice.sql
USE DiabetesDB;
GO

SELECT
    c.discharge_disposition_id,
    d.description,
    COUNT(*) AS patients
FROM dbo.diabetic_clean AS c
JOIN dbo.dim_discharge_disposition AS d
    ON c.discharge_disposition_id = d.discharge_disposition_id
WHERE c.discharge_disposition_id IN (11, 13, 14, 19, 20, 21)
GROUP BY c.discharge_disposition_id, d.description
ORDER BY c.discharge_disposition_id;

--9_Cleaning remove expired hospice.sql

USE DiabetesDB;
GO

DELETE FROM dbo.diabetic_clean
WHERE discharge_disposition_id IN (11, 13, 14, 19, 20, 21);
GO

SELECT COUNT(*) AS total_rows FROM dbo.diabetic_clean;


--10_cleaning_add_readmitted_flag_column.sql
USE DiabetesDB;
GO

ALTER TABLE dbo.diabetic_clean ADD readmitted_30 INT NULL;
GO

--10_Cleaning_fill_readmitted_flag.sql

USE DiabetesDB;
GO

UPDATE dbo.diabetic_clean
SET readmitted_30 = CASE WHEN readmitted = '<30' THEN 1 ELSE 0 END;
GO


--10 _Check_readmitted_flag.sql

USE DiabetesDB;
GO

SELECT readmitted, readmitted_30, COUNT(*) AS patients
FROM dbo.diabetic_clean
GROUP BY readmitted, readmitted_30
ORDER BY readmitted;


-- STAGE 3: DATA EXPLORATION
   --How are visits split by readmission outcome?
     -- 1_explore_outcome_split.sql
USE DiabetesDB;
GO

SELECT readmitted,
       COUNT(*) AS visits,
       CAST(100.0 * COUNT(*) / SUM(COUNT(*)) OVER () AS DECIMAL(5,2)) AS pct_of_visits
FROM dbo.diabetic_clean
GROUP BY readmitted
ORDER BY visits DESC;



-- Which age groups are readmitted most?
   -- 2_explore_age_group.sql
USE DiabetesDB;
GO

SELECT age,
       COUNT(*) AS visits,
       SUM(readmitted_30) AS readmitted_30_days,
       CAST(100.0 * SUM(readmitted_30) / COUNT(*) AS DECIMAL(5,2)) AS readmission_rate_pct
FROM dbo.diabetic_clean
GROUP BY age
ORDER BY age;


--Does race make a difference?
  -- 3_explore_race.sql
USE DiabetesDB;
GO

SELECT ISNULL(race, 'Unknown') AS race,
       COUNT(*) AS visits,
       SUM(readmitted_30) AS readmitted_30_days,
       CAST(100.0 * SUM(readmitted_30) / COUNT(*) AS DECIMAL(5,2)) AS readmission_rate_pct
FROM dbo.diabetic_clean
GROUP BY ISNULL(race, 'Unknown')
ORDER BY readmission_rate_pct DESC;


--Do longer hospital stays lead to more readmissions?
  --4_explore_length_of_stay.sql
USE DiabetesDB;
GO

SELECT time_in_hospital AS days_in_hospital,
       COUNT(*) AS visits,
       SUM(readmitted_30) AS readmitted_30_days,
       CAST(100.0 * SUM(readmitted_30) / COUNT(*) AS DECIMAL(5,2)) AS readmission_rate_pct
FROM dbo.diabetic_clean
GROUP BY time_in_hospital
ORDER BY time_in_hospital;



-- Do emergency admissions come back more than other types?
   -- 5_explore_admission_type.sql
USE DiabetesDB;
GO

SELECT t.description AS admission_type,
       COUNT(*) AS visits,
       SUM(c.readmitted_30) AS readmitted_30_days,
       CAST(100.0 * SUM(c.readmitted_30) / COUNT(*) AS DECIMAL(5,2)) AS readmission_rate_pct
FROM dbo.diabetic_clean AS c
JOIN dbo.dim_admission_type AS t
    ON c.admission_type_id = t.admission_type_id
GROUP BY t.description
ORDER BY readmission_rate_pct DESC;


-- Does where the patient went after discharge matter?
   -- 6_explore_discharge_destination.sql
USE DiabetesDB;
GO

SELECT d.description AS discharge_destination,
       COUNT(*) AS visits,
       SUM(c.readmitted_30) AS readmitted_30_days,
       CAST(100.0 * SUM(c.readmitted_30) / COUNT(*) AS DECIMAL(5,2)) AS readmission_rate_pct
FROM dbo.diabetic_clean AS c
JOIN dbo.dim_discharge_disposition AS d
    ON c.discharge_disposition_id = d.discharge_disposition_id
GROUP BY d.description
HAVING COUNT(*) >= 100
ORDER BY readmission_rate_pct DESC;


--Do more previous inpatient visits mean more readmissions?
  -- 7_explore_previous_inpatient_visits.sql
USE DiabetesDB;
GO

SELECT number_inpatient AS previous_inpatient_visits,
       COUNT(*) AS visits,
       SUM(readmitted_30) AS readmitted_30_days,
       CAST(100.0 * SUM(readmitted_30) / COUNT(*) AS DECIMAL(5,2)) AS readmission_rate_pct
FROM dbo.diabetic_clean
GROUP BY number_inpatient
ORDER BY number_inpatient;


-- Does changing diabetes medication make a difference?
   -- 8_explore_medication_change.sql
USE DiabetesDB;
GO

SELECT [change] AS medication_changed,
       diabetesMed AS on_diabetes_medication,
       COUNT(*) AS visits,
       SUM(readmitted_30) AS readmitted_30_days,
       CAST(100.0 * SUM(readmitted_30) / COUNT(*) AS DECIMAL(5,2)) AS readmission_rate_pct
FROM dbo.diabetic_clean
GROUP BY [change], diabetesMed
ORDER BY [change], diabetesMed;



--Does the A1C blood sugar result make a difference?
  -- 9_explore_a1c_result.sql
USE DiabetesDB;
GO

SELECT A1Cresult,
       COUNT(*) AS visits,
       SUM(readmitted_30) AS readmitted_30_days,
       CAST(100.0 * SUM(readmitted_30) / COUNT(*) AS DECIMAL(5,2)) AS readmission_rate_pct
FROM dbo.diabetic_clean
GROUP BY A1Cresult
ORDER BY readmission_rate_pct DESC;






/*
===============================================================================
  HEALTHCARE DATA ANALYTICS | DATA QUALITY & VALIDATION
-------------------------------------------------------------------------------
  Purpose : Validate row counts, duplicate records, null values, relationships,
            unmatched keys and date chronology across the project tables.
  Run     : 04 of 07 (after 03_Data_Load.sql)
===============================================================================
*/

use healthcare_analytics
Go

-- Total Row Validation

select 'Patients' as Tablename,count(*) as Total_Rows
from dbo.patients

union All

select 
'Encounters',count(*)
from dbo.encounters

union All

select 
'Observations',count(*)
from dbo.observations

union All

select 
'Medication',count(*)
from dbo.medications

union All

select 
'Condition',count(*)
from dbo.conditions

-- Duplicated Id Validation

select 
id,
count(*) as Duplicate_P_Id
from dbo.patients
group by id
having count(*)>1;

select 
id,
count(*) as Duplicate_E_Id
from dbo.encounters
group by id
having count(*)>1;

select 
Date,
PATIENT,
ENCOUNTER,
CODE,
Value,
Count(*) as Duplicated_O_Id
from dbo.observations
group by Date,
PATIENT,
ENCOUNTER,
CODE,
Value
having Count(*)>1;

Select 
[START]
      ,[STOP]
      ,[PATIENT]
      ,[PAYER]
      ,[ENCOUNTER]
      ,[CODE]
      ,[DESCRIPTION]
      ,[BASE_COST]
      ,[PAYER_COVERAGE]
      ,[DISPENSES]
      ,[TOTALCOST]
      ,[REASONCODE]
      ,[REASONDESCRIPTION],
count(*) as Duplicated_M_Id
from dbo.medications
group by [START]
      ,[STOP]
      ,[PATIENT]
      ,[PAYER]
      ,[ENCOUNTER]
      ,[CODE]
      ,[DESCRIPTION]
      ,[BASE_COST]
      ,[PAYER_COVERAGE]
      ,[DISPENSES]
      ,[TOTALCOST]
      ,[REASONCODE]
      ,[REASONDESCRIPTION]
having count(*) >1;

SELECT [START]
      ,[STOP]
      ,[PATIENT]
      ,[ENCOUNTER]
      ,[CODE]
      ,[DESCRIPTION],
      Count(*) as Duplicate_C_Record
  FROM dbo.conditions
  group by [START]
      ,[STOP]
      ,[PATIENT]
      ,[ENCOUNTER]
      ,[CODE]
      ,[DESCRIPTION] 
      having count(*) >1;

-- Null value verification

select 
count(*) as Total_Patients,
count(Deathdate) as Patient_DeathDate,
count(*)- Count(deathdate) as Missing_Deathdate,
sum(Case When Birthdate is null then 1 else 0
end) as Missing_Birthdate,
sum(Case When RACE is null then 1 else 0
end) as Missing_RACE,
sum(Case When GENDER is null then 1 else 0
end) as Missing_Gender,
sum(Case When ETHNICITY is null then 1 else 0
end) as Missing_Ethnicity,
sum(Case When CITY is null then 1 else 0
end) as Missing_City,
sum(Case When STATE is null then 1 else 0
end) as Missing_State
from dbo.patients

Select
sum(Case When START is null then 1 else 0
end) as Missing_start,
sum(Case When STOP is null then 1 else 0
end) as Missing_stop,
sum(Case When PATIENT is null then 1 else 0
end) as Missing_patient,
sum(Case When ENCOUNTERCLASS is null then 1 else 0
end) as Missing_encounterclass,
sum(Case When CODE is null then 1 else 0
end) as Missing_code,
sum(Case When DESCRIPTION is null then 1 else 0
end) as Missing_description
from dbo.encounters

Select
sum(Case When ENCOUNTER is null then 1 else 0
end) as Missing_encounter,
sum(Case When Date is null then 1 else 0
end) as Missing_date,
sum(Case When PATIENT is null then 1 else 0
end) as Missing_patient,
sum(Case When value is null then 1 else 0
end) as Missing_value,
sum(Case When Type is null then 1 else 0
end) as Missing_type,
sum(Case When Units is null then 1 else 0
end) as Missing_unit,
sum(Case When CODE is null then 1 else 0
end) as Missing_code,
sum(Case When DESCRIPTION is null then 1 else 0
end) as Missing_description
from dbo.observations

Select
sum(Case When ENCOUNTER is null then 1 else 0
end) as Missing_encounter,
sum(Case When START is null then 1 else 0
end) as Missing_start,
sum(Case When STOP is null then 1 else 0
end) as Missing_stop,
sum(Case When PATIENT is null then 1 else 0
end) as Missing_patient,
sum(Case When PAYER is null then 1 else 0
end) as Missing_payer,
sum(Case When BASE_COST is null then 1 else 0
end) as Missing_Base_cost,
sum(Case When PAYER_COVERAGE is null then 1 else 0
end) as Missing_payer_coverage,
sum(Case When CODE is null then 1 else 0
end) as Missing_code,
sum(Case When DESCRIPTION is null then 1 else 0
end) as Missing_description,
sum(Case When DISPENSES is null then 1 else 0
end) as Missing_dispenses,
sum(Case When TOTALCOST is null then 1 else 0
end) as Missing_totalcost,
sum(Case When REASONCODE is null then 1 else 0
end) as Missing_reasoncode,
sum(Case When REASONDESCRIPTION is null then 1 else 0
end) as Missing_reason_description
from dbo.medications

Select
sum(Case When START is null then 1 else 0
end) as Missing_start,
sum(Case When STOP is null then 1 else 0
end) as Missing_stop,
sum(Case When PATIENT is null then 1 else 0
end) as Missing_patient,
sum(Case When ENCOUNTER is null then 1 else 0
end) as Missing_encounter,
sum(Case When CODE is null then 1 else 0
end) as Missing_code,
sum(Case When DESCRIPTION is null then 1 else 0
end) as Missing_description
from dbo.conditions

-- Check missing Observation Record

select 
type,
count (*) as Missing_Encounter_row
from dbo.observations
where ENCOUNTER is null
group by type
order by Missing_Encounter_row desc;

select
count(*) patient_matched_count
from dbo.observations O
inner join dbo.patients P
on O.PATIENT = P.Id
where O.ENCOUNTER is null

select 
count(distinct O.PATIENT) as patients_with_encounters
from dbo.observations O
inner join dbo.encounters E
on O.PATIENT = E.PATIENT
where O.ENCOUNTER is null;

select 
count(*) as observation_without_patientencounter
from dbo.observations O
where O.ENCOUNTER is null
and not exists(
select 1
from dbo.encounters E
where E.PATIENT = o.PATIENT
);

Select 
Count(*) as Total_Encounters,
Count(P.Id) as Matched_PatientIDs,
Count (*) - Count (P.Id) as Unmatched_PatientIDs
from dbo.encounters E
left join dbo.patients P
on E.PATIENT = P.Id;  

Select 
count (*) as Total_Observation_with_Encounter,
count (E.Id) as Matched_EncounterIDs,
Count (*) - Count (E.Id) as Unmatched_EncounterIDs
from dbo.observations O
Left join dbo.encounters E
on O.ENCOUNTER = E.Id
Where O.ENCOUNTER is not null;

-- Medication Patient IDs Validation

select 
count (*) as Total_Medication,
Count (P.Id) as Matched_Patient_IDs,
Count (*) - count (P.Id) as Unmatched_IDs
from dbo.medications M
left join dbo.patients P
on M.PATIENT = P.Id


Select 
count (*) as Total_Medication,
count (E.id) as Matched_Encounter_IDs,
count (*) - Count (E.Id) as Unmatched_Encounter_IDs
from dbo.medications M
left join dbo.encounters E
on M.ENCOUNTER = E.Id;

-- Condition Patient IDs Validation

select 
count (*) as Total_Condition,
Count (P.Id) as Matched_Patient_IDs,
Count (*) - count (P.Id) as Unmatched_IDs
from dbo.conditions C
left join dbo.patients P
on C.PATIENT = P.Id;

Select 
count (*) as Total_Condition,
count (E.id) as Matched_Encounter_IDs,
count (*) - Count (E.Id) as Unmatched_Encounter_IDs
from dbo.conditions C
left join dbo.encounters E
on C.ENCOUNTER = E.Id
where C.ENCOUNTER is not null;

                                                                 -- Date Validation & Chronology

-- Future Time

Select 
sum(Case when [start]> GETDATE() then 1 else 0 
end) as Future_Start,
sum(Case when [stop]> GETDATE() then 1 else 0 
end) as Future_Stop
from dbo.encounters;

-- Future Dates

select 
sum(Case when Birthdate > getdate() then 1 else 0
end) as Future_Birthdate,
sum(Case when Deathdate > getdate() then 1 else 0
end) as Future_Deathdate
from dbo.patients;

-- Condition Future Date Validation

Select 
sum(Case when [start]> GETDATE() then 1 else 0 
end) as Future_Start,
sum(Case when [stop]> GETDATE() then 1 else 0 
end) as Future_Stop
from dbo.medications;

-- Medication Future Date Validation

Select 
sum(Case when [start]> GETDATE() then 1 else 0 
end) as Future_Start,
sum(Case when [stop]> GETDATE() then 1 else 0 
end) as Future_Stop
from dbo.conditions;

                                                -- Final key validation

                                              
select 
count (*) as Total_Row,
count (Id) as Non_Null_Id,
count (distinct id) as Unique_Id,
count (*) - count (Id) as Null_IDs,
count (Id) - count (distinct Id) as Duplicate_IDs
from dbo.patients

select 
count (*) as Total_Row,
count (Id) as Non_Null_Id,
count (distinct id) as Unique_Id,
count (*) - count (Id) as Null_IDs,
count (Id) - count (distinct Id) as Duplicate_IDs
from dbo.encounters

/*
===============================================================================
  HEALTHCARE DATA ANALYTICS | ANALYTICAL VIEWS
-------------------------------------------------------------------------------
  Purpose : Create or update reusable SQL views for Power BI and reporting.
  Run     : 07 of 07 (after 02_Table_Schema.sql and 03_Data_Load.sql)
  Output  : dbo.vw_* analytical views.
===============================================================================
*/

Use Healthcare_Analytics
Go

Create or Alter view dbo.vw_Patient_Gender_Analysis
AS
Select 
case when Upper(Trim(Gender)) = 'F' Then 'Female'
     when Upper(Trim(Gender)) = 'M' Then 'Male'
else 'n/a'
end as Gender,
count (*) As Total_Row,
cast(
count (*)*100.0/
sum(count(*)) over ()
as Decimal(5,2)
) as Percentages
from dbo.patients
group by GENDER
Go

-- Patient age Anaylsis

create or alter view dbo.vw_Patient_age_Anaylsis
As
with ReferenceDate as
(select Max (Start) as MaxDate
from dbo.encounters
),
PatientAge as
(
select 
P.id,
datediff (Year,P.Birthdate,R.MaxDate)
-
Case when DATEADD(
Year,
datediff(Year,P.Birthdate,R.maxdate),
P.Birthdate
) > R.Maxdate
then 1 else 0
end as Age
from dbo.patients P
cross Join ReferenceDate R
where p.Birthdate is not null
)
select
case 
      when Age Between 0 and 17 Then 'Children'
      when Age Between 18 and 59 Then 'Adult'
      when Age >= 60 then 'Senior Citizens'
      Else 'Invalid age'
end as Age_Grp,
count (*) as Total_Patients,
Cast(
Count (*) * 100.0 / sum(Count(*)) Over()
as Decimal(5,2)
) as Percentages
from PatientAge
group by 
case 
      when Age Between 0 and 17 Then 'Children'
      when Age Between 18 and 59 Then 'Adult'
      when Age >= 60 then 'Senior Citizens'
      Else 'Invalid age'
      End
Go

-- Age grp-wise Encounter Analysis

Create or alter view dbo.vw_Age_grp_Encounter_Analysis
as
with ReferenceDate as
(select Max (Start) as MaxDate
from dbo.encounters
),
PatientAge as
(
select 
P.id,
datediff (Year,P.Birthdate,R.MaxDate)
-
Case when DATEADD(
Year,
datediff(Year,P.Birthdate,R.maxdate),
P.Birthdate
) > R.Maxdate
then 1 else 0
end as Age
from dbo.patients P
cross Join ReferenceDate R
where p.Birthdate is not null
),
EncounterAge as
(
select
E.Id as encounter_Id,
E.patient,
A.Age,
case 
      when A.Age Between 0 and 17 Then 'Children'
      when A.Age Between 18 and 59 Then 'Adult'
      when A.Age >= 60 then 'Senior Citizens'
      Else 'Invalid age'
end as Age_Grp
from dbo.encounters E
inner join patientAge A
on E.PATIENT = A.Id
)
Select 
Age_Grp,
count (*) as Total_Encounters,
count (Distinct Patient) as Unique_Patients,
Cast(
Count (*) * 100.0 / sum(Count(*)) Over()
as Decimal(5,2)
) as Encounter_Percentages
from EncounterAge
group by Age_Grp
Go

-- Encounter Class Distribution

Create or alter view dbo.vw_Encounter_Class_Analysis
As
select 
ENCOUNTERCLASS,
count (*) Total_Encounters,
Cast(
Count(*) * 100.0/
sum(Count(*)) over ()
as decimal (5,2)
) as percentage
from dbo.encounters
Group by ENCOUNTERCLASS
Go

-- Encounter Yearly Trend Distribution

Create or alter view dbo.vw_Encounter_Yearly_Trend_Analysis
As
select
Year(Start) as Encounter_Year,
Count (*) as Total_encounters
from dbo.encounters
where Start is not null
group by Year(Start)
GO

-- Top 10 Medication By patients

Create or alter view dbo.vw_Medication_By_patients
As
select top 10
DESCRIPTION as Medication_Name,
count(*) Total_Record,
count(distinct PATIENT) As Total_Patients,
sum (TOTALCOST) as Total_Medication_Cost
from dbo.medications
where DESCRIPTION is not null
group by DESCRIPTION
Go

-- Top 10 most common Medical Condition

Create or alter view dbo.vw_common_Medical_Condition
As
select top 10
DESCRIPTION,
count(distinct PATIENT) As Total_Patients
from dbo.conditions
where DESCRIPTION is not null
group by DESCRIPTION
Go

-- Top 10 most common Clinical Observation

Create or alter view dbo.vw_common_Clinical_Observation
As
select top 10
DESCRIPTION as Observation_Name,
count (*) as Total_Records,
count(distinct PATIENT) As Total_Patients
from dbo.observations
where DESCRIPTION is not null
group by DESCRIPTION
Go
-- Gender-wise Encounter analysis

Create or alter view dbo.vw_Gender_wise_Encounter_analysis
As
select 
P.Gender,
E.ENCOUNTERCLASS,
count(*) as Total_Encounters,
count (distinct E.PATIENT) as Unique_Patients
from dbo.encounters E
left join dbo.patients P
on E.PATIENT = P.Id
group by P.Gender,
E.ENCOUNTERCLASS
Go
-- Condition_wise Encounter & Patient Analysis

Create or alter view dbo.vw_Encounter_and_Patient_Analysis
As
select top 10
C.DESCRIPTION as Medical_Condition,
count(distinct C.PATIENT) As Total_Patients,
count(distinct C.ENCOUNTER) As Total_encounters
from dbo.conditions C
inner join dbo.encounters E
on C.ENCOUNTER = E.Id
and C.PATIENT = E.PATIENT
inner join dbo.patients P
on C.PATIENT = P.Id
where C.DESCRIPTION is not null
group by C.DESCRIPTION
Go

-- Encounter cost analysis

Create or alter view dbo.vw_Encounter_cost_analysis
As
select
E.Encounterclass,
sum(E.BASE_ENCOUNTER_COST) as Total_Cost,
sum(E.Total_Claim_Cost) as Total_Claim_Cost,
sum(E.PAYER_COVERAGE) as Total_Payer
from dbo.encounters as E
group by E.ENCOUNTERCLASS
Go

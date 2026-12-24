/*
===============================================================================
  HEALTHCARE DATA ANALYTICS | DATA MODEL & RELATIONSHIP VALIDATION
-------------------------------------------------------------------------------
  Purpose : Check Patient/Encounter consistency for Medication, Condition
            and Observation records.
  Run     : 05 of 07 (after 04_Data_Validation.sql)
===============================================================================
*/

-- Data Modelling and relationship

use Healthcare_Analytics
Go

select
'Medication' as Table_name,
Count (*) as Total_row,
sum( case
when E.Id is null then 1
when M.Patient <> E.Patient then 1 else 0
end) AS Relationship_Issue 
from dbo.medications M
left join dbo.encounters E
on M.ENCOUNTER = E.Id

Union all

Select 
'Condition' Table_Name,
count (*) as Total_Row,
sum (Case
when E.Id is null then 1
when C.Patient <> E.Patient then 1 else 0
end) as Relationship_Issue
from dbo.conditions C
left join dbo.encounters E
on C.ENCOUNTER = E.Id

union all

Select 
'Observation' Table_Name,
count (*) as Total_Row,
sum (Case
when O.ENCOUNTER is not null 
and E.Id is null  then 1
when O.ENCOUNTER is not null
and O.Patient <> E.Patient then 1 else 0
end) as Relationship_Issue
from dbo.observations O
left join dbo.encounters E
on O.ENCOUNTER = E.Id;

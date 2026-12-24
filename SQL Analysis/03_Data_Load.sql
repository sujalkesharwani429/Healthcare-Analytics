/*
===============================================================================
  HEALTHCARE DATA ANALYTICS | DATA LOAD
-------------------------------------------------------------------------------
  Purpose : Load the cleaned CSV files into the project tables using BULK INSERT.
  Run     : 03 of 07 (after 02_Table_Schema.sql)
  Input   : Cleaned Patient, Encounter, Observation, Medication and Condition CSVs
  IMPORTANT: Update the CSV file paths below to match your local machine.
===============================================================================
*/

use Healthcare_Analytics;
Go

Bulk insert dbo.patients
from 'C:\Path\To\10k_synthea_covid19_csv\Python\Patient_CLeaned.csv'
with
(
Format = 'CSV',
Firstrow = 2,
Fieldquote = '"',
tablock
);
Go

print ('-------------------------------------Patient Table Load----------------------------------------')

Bulk insert dbo.encounters
from 'C:\Path\To\10k_synthea_covid19_csv\Python\Encounter_Cleaned.csv'
with
(
Format = 'CSV',
Firstrow = 2,
Fieldquote = '"',
tablock
);
Go

print ('-------------------------------------Encounter Table Load----------------------------------------')

Bulk insert dbo.Observations
from 'C:\Path\To\10k_synthea_covid19_csv\Python\Observations_CLeaned.csv'
with
(
Format = 'CSV',
Firstrow = 2,
Fieldquote = '"',
tablock
);
Go

print ('-------------------------------------Observation Table Load----------------------------------------')

Bulk insert dbo.Medications
from 'C:\Path\To\10k_synthea_covid19_csv\Python\Medication_CLeaned.csv'
with
(
Format = 'CSV',
Firstrow = 2,
Fieldquote = '"',
tablock
);
Go

print ('-------------------------------------Medication Table Load----------------------------------------')

Bulk insert dbo.conditions
from 'C:\Path\To\10k_synthea_covid19_csv\Python\Conditions_CLeaned.csv'
with
(
Format = 'CSV',
Firstrow = 2,
Fieldquote = '"',
tablock
);
Go

print ('-------------------------------------Condition Table Load----------------------------------------')

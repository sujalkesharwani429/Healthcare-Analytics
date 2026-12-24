"""
Healthcare Analytics
--------------------
Script: data_cleaning.py

Purpose:
    Data-quality checks and cleaning operations for the Synthea healthcare
    CSV dataset.

Expected input folder:
    ../datasets/raw/
        patients.csv
        encounters.csv
        observations.csv
        medications.csv
        conditions.csv

The script reports validation results. Optional cleaned-file exports are
left commented out in the original workflow.
"""

from pathlib import Path

import pandas as pd


# =============================================================================
# CONFIGURATION
# =============================================================================

# Expected repository structure:
# Healthcare-Analytics/
# ├── datasets/
# │   └── raw/
# └── python/
#     └── data_cleaning.py

DATASET_DIR = Path(__file__).resolve().parent.parent / "datasets" / "raw"

if not DATASET_DIR.exists():
    raise FileNotFoundError(
        f"Dataset folder not found: {DATASET_DIR}\n"
        "Update DATASET_DIR to the location of your raw CSV files."
    )

# =============================================================================
# OBSERVATIONS — DATA QUALITY & CLEANING
# =============================================================================

observation_path= (DATASET_DIR / "observations.csv")

observations= pd.read_csv(observation_path)

# Duplicate Row 

print ("Duplicated Row:=",observations.duplicated(keep=False).sum()) 

Duplicate_row= observations.duplicated(keep=False)

print (Duplicate_row.head(10)) 

# cleaning  Duplicated Data

observation_Clean= observations.drop_duplicates()

print ("Original Row:=",len(observations))
print ("Clean Row:=",len(observation_Clean))
print ("Remove Row:=",len(observations)- len(observation_Clean))

# Missing Value Check

print (observation_Clean.isnull().sum())

observation_Clean["DATE"]=pd.to_datetime(observation_Clean["DATE"],
                                         errors="coerce"
                                         )

print ("Invalid Dates:=",observation_Clean["DATE"].isnull().sum())

# Missing encounter Investigation

missing_encounter= observation_Clean[observation_Clean["ENCOUNTER"].isna()]

print ("Total Row:=",len(observation_Clean))
print ("Missing Encounter:=",len(missing_encounter))
print ("Sample Record:=",missing_encounter.head(5).to_string())

# Missing Unit Investigation

missing_unit= observation_Clean["UNITS"].isna().sum()

print ("\nTotal Row:=",len(observation_Clean))
print ("\nMissing Unit:=",missing_unit)
print (observation_Clean[observation_Clean["UNITS"].isna()]["DESCRIPTION"].value_counts().head(5))

# Numeric Value investigation 

numeric_Value=pd.to_numeric(observation_Clean["VALUE"],
                errors="coerce"
)

print ("Total Value:=",numeric_Value.count())
print ("Max Value:=",numeric_Value.max())
print ("Min Value:=",numeric_Value.min())

# Max & Min Value Records

max_idx= numeric_Value.idxmax()
min_idx= numeric_Value.idxmin()

print ("\nMax Records:=",observation_Clean.loc[max_idx,
["DATE","DESCRIPTION","VALUE","UNITS"]
])                                                                                 

print ("\nMin Records:=",observation_Clean.loc[min_idx,
["DATE","DESCRIPTION","VALUE","UNITS"]
])

# Negative Value Check

negative_Value= observation_Clean[numeric_Value<0]

print ("Negative Data",len(negative_Value))

print (negative_Value[
  ["DESCRIPTION","VALUE","UNITS"]  
].head(5))

# Save Cleaned Observation Data

'''observation_Clean.to_csv("Observations_Cleaned.csv",index=False)

print ("Cleaned File Saved")'''

print ("Original Record:=",len(observations))
print ("Cleaned Data:=",len(observation_Clean))
print ("Duplicate row:=",observation_Clean.duplicated().sum())

print ("\n-------------------------------------Observation Cleaning Complete----------------------------------\n")



# =============================================================================
# PATIENTS — DATA QUALITY & VALIDATION
# =============================================================================

patient_path= (DATASET_DIR / "patients.csv")
patients= pd.read_csv(patient_path)

# Patient info and duplicate data check 

print ("Total Row:=",patients.info())
print ("Duplicate Data:=",patients.duplicated().sum())
print ("Unique Data:=",patients["Id"].nunique())
print ("Duplicate ID Data:=",patients["Id"].duplicated().sum())

# Deatdate Investigation

missing_death= patients[patients["DEATHDATE"].isna()]

print ("\nMissing Death Data:=",len(missing_death))

print ("\nSample Record")
print (missing_death[
    ["Id","BIRTHDATE","DEATHDATE"]
].head(5))

# Birthdate Validation

patients["BIRTHDATE"]=pd.to_datetime(patients["BIRTHDATE"],
                                     errors="coerce"
                                     )

print ("\nInvalid Birthdate:=",patients["BIRTHDATE"].isna().sum())
print ("\nEarliest Birtdate:=",patients["BIRTHDATE"].min())
print ("\nLatest Birtdate:=",patients["BIRTHDATE"].max())

# Logical Relationship Death before birth

death_date=pd.to_datetime(patients["DEATHDATE"],errors="coerce")

invalid_death_dates= (death_date.notna()&(death_date < patients["BIRTHDATE"]))

print ("\nDEATH before BIRTH:=",invalid_death_dates)

# Save Cleaned Observation Data

'''patients.to_csv("Patient_Cleaned.csv",index=False)

print ("Cleaned File Saved")'''

print ("\n-------------------------------------Patient Cleaning Complete----------------------------------\n")



# =============================================================================
# ENCOUNTERS — DATA QUALITY & VALIDATION
# =============================================================================

encounter_path= (DATASET_DIR / "encounters.csv")
encounters= pd.read_csv(encounter_path)

print ("Total Row:=",len(encounters))
print ("\nTotal Column:=",len(encounters.columns))

# Missing Value Check

print ("\nmissing Value:=",encounters.isnull().sum())

# Duplicate & Unique Value check

print ("\nDuplicate Value:=",encounters.duplicated().sum())

print ("Unique Value:=",encounters.nunique())

print ("Duplicate ID:=",encounters["Id"].duplicated().sum())

# Dates Logical Validation

encounters["START"]=pd.to_datetime(encounters["START"],
                                   errors="coerce"
                                   )

encounters["STOP"]=pd.to_datetime(encounters["STOP"],
                                   errors="coerce"
                                   )

invalid_Dates= (encounters["STOP"].notna() &
(encounters["STOP"]< encounters["START"])
)

print ("\nInvalid Date Sequence:=",invalid_Dates.sum())

# Cost Validation

print ("\nEqual Cost Record:=",
    encounters["BASE_ENCOUNTER_COST"]==
    encounters["TOTAL_CLAIM_COST"].sum()
)

Cost_diff=encounters["BASE_ENCOUNTER_COST"]!= encounters["TOTAL_CLAIM_COST"]

print (Cost_diff.head(5).to_string())

# Unmatched Patient Id

print ("\nUnmatched Patient Id:=",(encounters["PATIENT"].isin(patients["Id"])).sum())

print ("\nEncounter Patient",encounters["PATIENT"].head(5).to_string())
print ("\nPatient Id",patients["Id"].head(5).to_string())
print ("\nEncounter Patient",encounters["PATIENT"].dtype)
print ("\nPatient Id",patients["Id"].dtype)

print ("\nmatched Patient Id:=",len(set(encounters["PATIENT"])& set(patients["Id"])))

# Save Cleaned Observation Data

'''encounters.to_csv("Encounter_Cleaned.csv",index=False)

print ("Cleaned File Saved")'''

print ("\n-------------------------------------Encounter Cleaning Complete----------------------------------\n")



# =============================================================================
# MEDICATIONS — DATA QUALITY & CLEANING
# =============================================================================

medication_path= (DATASET_DIR / "medications.csv")
medications= pd.read_csv(medication_path)

print (medications.info())

# Check Duplication & unique data

print ("\nDuplicsate Data:=",medications.duplicated().sum())

# Drop Duplicate Data

Medication_Clean= medications.drop_duplicates()
print ("\nDuplicate Removal:=",len(Medication_Clean))

# Dates Valiations

Medication_Clean["START"]=pd.to_datetime(Medication_Clean["START"],
                                         errors="coerce"
                                         )

Medication_Clean["STOP"]=pd.to_datetime(Medication_Clean["STOP"],
                                         errors="coerce"
                                         )

invalid_Date= (Medication_Clean["STOP"].notna()&
(Medication_Clean["STOP"] < Medication_Clean["START"])
)

print ("\nStop Before Start:=",invalid_Date)

# Cost Calculation Validation

expected_Calculate= (Medication_Clean["BASE_COST"]*Medication_Clean["DISPENSES"]).round(2)
Actual_Cost= Medication_Clean["TOTALCOST"].round(2)

Cost_Mismatched= Actual_Cost!= expected_Calculate

print ("\nCost Mismatch:=",Cost_Mismatched.sum())

# Patient id Validation

Matched_Patients= Medication_Clean["PATIENT"].isin(patients["Id"])

print ("\nMatched Patient Id:=",Matched_Patients.sum())

# Save Cleaned Observation Data

'''Medication_Clean.to_csv("Medication_Cleaned.csv",index=False)

print ("Cleaned File Saved")'''

print ("\n-------------------------------------Medication Cleaning Complete----------------------------------\n")



# =============================================================================
# CONDITIONS — DATA QUALITY & VALIDATION
# =============================================================================

condition_path= (DATASET_DIR / "conditions.csv")
conditions= pd.read_csv(condition_path)

print (conditions.info())
print ("\nMissing Value:=",conditions.isnull().sum())

# Duplicate Value 

print ("Duplicate Record:=",conditions.duplicated().sum())

# Date Validation

conditions["START"]=pd.to_datetime(conditions["START"],
                                   errors="coerce"
                                   )

conditions["STOP"]=pd.to_datetime(conditions["STOP"],
                                   errors="coerce"
                                   )

Invalid_Dates= (
    conditions["STOP"].notna()&
    (conditions["STOP"]< conditions["START"])
)

print ("Stop Before Start:=",Invalid_Dates.sum())

# Code and Description consistency

code_description= conditions.groupby("CODE")["DESCRIPTION"].nunique()

print ("\nCode With Many descrption:=", (code_description >1).sum())

inconsistant_Codes= code_description[code_description >1].index

print (
    conditions.loc[
        conditions["CODE"].isin(inconsistant_Codes),["CODE","DESCRIPTION"]
    ].drop_duplicates().sort_values("CODE")
)

# Patient Id Linkage

matched_Patient= conditions["PATIENT"].isin(patients["Id"])

print ("\nMatched Patient Id:=",matched_Patient.sum())

# Encounter Id Linkage

matched_Encounter= conditions["ENCOUNTER"].isin(encounters["Id"])

print ("\nMatched Encounter Id:=",matched_Encounter.sum())

# Save Cleaned Observation Data

'''conditions.to_csv("Conditions_Cleaned.csv",index=False)

print ("Cleaned File Saved")'''

print ("\n-------------------------------------Condition Cleaning Complete----------------------------------\n")

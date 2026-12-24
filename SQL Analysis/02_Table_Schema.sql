/*
===============================================================================
  HEALTHCARE DATA ANALYTICS | TABLE SCHEMA
-------------------------------------------------------------------------------
  Purpose : Create the five project tables and define their column structures.
  Run     : 02 of 07 (after 01_Database_Initialization.sql)
  Tables  : patients, encounters, observations, medications, conditions
===============================================================================
*/

use Healthcare_Analytics;
Go
	
create table dbo.patients
(
Id varchar (50) not null,
Birthdate Date,
Deathdate Date,
SSN	varchar(50),
DRIVERS varchar(50),
PASSPORT varchar(50), 	
PREFIX varchar(50),	
FIRST varchar(100),
LAST varchar(100),	
SUFFIX varchar(50),	
MAIDEN varchar(100),
MARITAL varchar(50),
RACE varchar(50),
ETHNICITY varchar(50),
GENDER varchar(50),
BIRTHPLACE varchar (200),	
ADDRESS varchar (200),
CITY varchar(100),
[STATE] varchar(100),
COUNTY varchar(100),
ZIP varchar (20),
LAT decimal (12,8),
LON decimal (12,8),
HEALTHCARE_EXPENSES decimal (18,2),
HEALTHCARE_COVERAGE decimal (18,2)
);
Go

-- encounter Table
IF OBJECT_ID('dbo.encounters', 'U') IS NOT NULL
    DROP TABLE dbo.encounters;
GO
Create Table dbo.encounters
(
Id varchar (36) not null,
[START] Datetimeoffset(0),
[STOP] Datetimeoffset(0),
PATIENT varchar (36),
ORGANIZATION varchar (36),
PROVIDER varchar (36),
PAYER varchar (36),
ENCOUNTERCLASS varchar (36),
CODE varchar (36),
DESCRIPTION varchar (250),
BASE_ENCOUNTER_COST decimal (18,2),
TOTAL_CLAIM_COST decimal (18,2),
PAYER_COVERAGE decimal (18,2),
REASONCODE varchar (50),
REASONDESCRIPTION varchar (255)
);
Go

-- Medication Table

Create Table dbo.medications
(
[START] Date, 
[STOP] Date,
PATIENT varchar (36),
PAYER varchar (36),
ENCOUNTER varchar (36),
CODE varchar (50),
DESCRIPTION varchar (500),
BASE_COST decimal (18,2),
PAYER_COVERAGE decimal (18,2),
DISPENSES INT,
TOTALCOST decimal (18,2),
REASONCODE varchar (50),
REASONDESCRIPTION varchar (250)
);
Go

--Condition Table

Create Table dbo.conditions
(
[START] Date, 
[STOP] Date,
PATIENT varchar (36),
ENCOUNTER varchar (36),
CODE varchar (50),
DESCRIPTION varchar (250)
);
Go

-- Observation Table

Create Table dbo.observations
(
[Date] date,
PATIENT varchar (36),
ENCOUNTER varchar (36),
CODE varchar (50),
DESCRIPTION varchar (250),
[Value] varchar (100),
Units varchar (100),
[Type] varchar (30)
);
Go

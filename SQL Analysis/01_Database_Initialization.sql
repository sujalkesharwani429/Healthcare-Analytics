/*
===============================================================================
  HEALTHCARE DATA ANALYTICS | DATABASE INITIALIZATION
-------------------------------------------------------------------------------
  Purpose : Create the project database and verify the active database.
  Run     : 01 of 07
  Platform: Microsoft SQL Server
===============================================================================
*/

CREATE DATABASE Healthcare_Analytics;
GO

use Healthcare_Analytics;
Go
select DB_NAME()as Current_Database;

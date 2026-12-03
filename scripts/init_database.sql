/*
=============================================================
Create Database & Schemas
=============================================================
Script Purpose:
 This scripts creates a new database named 'DataWarehouse' after checking if it already exist.
 If the database exist, it is dropped and recreated. Additionally, the script sets up three schemas within 
the database: 'bronze', 'silver', & 'gold'

Warning: 
  Running this script will drop the enteire 'DataWarehouse' database if it exist.
  All data in the database will permanently deleted. Proceed with caution 
  and ensure you have proper backups before running this script.
*/

Use master;
GO

-- Drop and recreate the 'DataWarehouse' database
IF EXISTS (SELECT 1 FROM sys.database WHERE name = 'DataWarehouse')
BEGIN
  ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
  DROP DATABASE Warehouse;
END;
GO

CREATE DATABASE DataWarehouse;
GO

USE DataWarehouse;
GO

-- Create Schemas
CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

CREATE SCHEMA gold ;
GO


 

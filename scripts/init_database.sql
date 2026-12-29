/*
=============================================================
Create Database and Schemas
=============================================================
Script Purpose:
    This script creates a new database named 'DataWarehouse' after checking if it already exists.
    If the database exists, it is dropped and recreated. Additionally, the script sets up three schemas
    within the database: 'bronze', 'silver', and 'gold'.

WARNING:
    Running this script will drop the entire 'DataWarehouse' database if it exists.
    All data in the database will be permanently deleted. Proceed with caution
    and ensure you have proper backups before running this script.
*/

-- Use the master database so this script can create or drop DataWarehouse.
USE master;

-- If the database already exists, remove it before creating a clean copy.
IF EXISTS (SELECT 1 FROM sys.databases WHERE name='DataWarehouse')
BEGIN
  -- Restrict access to one session; disconnect other sessions immediately and
  -- roll back their uncommitted transactions so the database can be dropped.
  ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;

  -- This deletes the existing database and all of its data.
  DROP DATABASE DataWarehouse;
END
GO

-- Create a fresh DataWarehouse database.
CREATE DATABASE DataWarehouse;
GO

-- Run subsequent setup statements in the newly created database.
USE DataWarehouse;
GO

-- Create schemas for the bronze, silver, and gold data layers.
CREATE SCHEMA bronze;
GO
CREATE SCHEMA silver;
GO
CREATE SCHEMA gold;

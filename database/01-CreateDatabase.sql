/*
 * Supply Chain Analytics Warehouse
 * Project #36 - Complete Database Implementation
 * SQL Server 2008/2012
 * Technology: MSSQL, SSIS
 * Created: 2013
 */

USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = 'SupplyChainDW')
BEGIN
    ALTER DATABASE SupplyChainDW SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE SupplyChainDW;
END
GO

CREATE DATABASE SupplyChainDW
ON PRIMARY
(
    NAME = 'SupplyChainDW_Data',
    FILENAME = 'C:\SQLData\SupplyChainDW_Data.mdf',
    SIZE = 100MB,
    MAXSIZE = 5GB,
    FILEGROWTH = 10MB
)
LOG ON
(
    NAME = 'SupplyChainDW_Log',
    FILENAME = 'C:\SQLData\SupplyChainDW_Log.ldf',
    SIZE = 50MB,
    MAXSIZE = 1GB,
    FILEGROWTH = 5MB
);
GO

ALTER DATABASE SupplyChainDW SET RECOVERY SIMPLE;
ALTER DATABASE SupplyChainDW SET AUTO_UPDATE_STATISTICS ON;
GO

USE SupplyChainDW;
GO

PRINT 'Database SupplyChainDW created successfully';
PRINT 'Project: Supply Chain Analytics Warehouse';
PRINT 'Description: Procurement, logistics, and inventory data integration';
GO

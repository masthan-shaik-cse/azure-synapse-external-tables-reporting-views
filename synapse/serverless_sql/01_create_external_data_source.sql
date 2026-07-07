-- Replace placeholders before running in Synapse Serverless SQL.
IF DB_ID('<database-name>') IS NULL
    CREATE DATABASE [<database-name>];
GO

USE [<database-name>];
GO

-- Create a master key in your lab database if your credential approach requires it.
-- CREATE MASTER KEY ENCRYPTION BY PASSWORD = '<strong-placeholder-password>';

-- Managed identity example. Configure ADLS permissions in Azure before querying.
IF NOT EXISTS (SELECT 1 FROM sys.database_scoped_credentials WHERE name = 'cred_synapse_managed_identity')
CREATE DATABASE SCOPED CREDENTIAL cred_synapse_managed_identity
WITH IDENTITY = 'Managed Identity';
GO

IF NOT EXISTS (SELECT 1 FROM sys.external_data_sources WHERE name = 'ds_adls_sales')
CREATE EXTERNAL DATA SOURCE ds_adls_sales
WITH (
    LOCATION = 'abfss://<container-name>@<storage-account-name>.dfs.core.windows.net',
    CREDENTIAL = cred_synapse_managed_identity
);
GO

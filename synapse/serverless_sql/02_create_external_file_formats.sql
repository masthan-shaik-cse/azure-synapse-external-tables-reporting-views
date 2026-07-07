USE [<database-name>];
GO

IF NOT EXISTS (SELECT 1 FROM sys.external_file_formats WHERE name = 'ff_csv_with_header')
CREATE EXTERNAL FILE FORMAT ff_csv_with_header
WITH (
    FORMAT_TYPE = DELIMITEDTEXT,
    FORMAT_OPTIONS (
        FIELD_TERMINATOR = ',',
        STRING_DELIMITER = '"',
        FIRST_ROW = 2,
        USE_TYPE_DEFAULT = TRUE
    )
);
GO

IF NOT EXISTS (SELECT 1 FROM sys.external_file_formats WHERE name = 'ff_parquet')
CREATE EXTERNAL FILE FORMAT ff_parquet
WITH (
    FORMAT_TYPE = PARQUET
);
GO

# Synapse Setup

## Synapse Workspace
Create an Azure Synapse workspace connected to an ADLS Gen2 storage account. Use a learning resource group and avoid committing workspace-specific secrets.

## ADLS Linked Access Concept
Synapse needs permission to read files from ADLS. In a lab, this may be handled through managed identity access to the storage container.

## Script Execution Order
Run the Serverless SQL scripts in this order:

1. `01_create_external_data_source.sql`
2. `02_create_external_file_formats.sql`
3. `03_create_external_tables.sql`
4. `04_create_reporting_views.sql`
5. `05_validation_queries.sql`

## Serverless SQL Pool Usage
Open Synapse Studio, connect to the built-in Serverless SQL Pool, select the database, and run the scripts after replacing placeholders.

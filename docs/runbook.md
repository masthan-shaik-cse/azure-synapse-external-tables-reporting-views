# Runbook

## Run Steps
1. Generate local sample files.
2. Upload files to ADLS raw folders.
3. Run the Synapse notebook if Parquet preparation is required.
4. Execute Serverless SQL scripts in numeric order.
5. Run validation queries.
6. Connect Power BI basics to reporting views.

## External Table Path Issues
If a query returns no rows or fails, confirm:

- Storage account and container placeholders were replaced.
- Folder paths match actual ADLS paths.
- CSV headers match external table definitions.
- Managed identity or credential access is configured.

## Validation Process
Use `05_validation_queries.sql` after every setup change. Start with row counts, then check nulls, duplicates, and sample aggregations.

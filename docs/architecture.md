# Architecture

```text
Local synthetic CSV files
            |
            v
ADLS raw folder
            |
            v
Synapse Spark notebook
  - read CSV
  - clean and cast
  - write Parquet
            |
            v
Synapse Serverless SQL
  - external data source
  - external file formats
  - external tables
            |
            v
Reporting SQL views
            |
            v
Power BI basics
```

The SQL scripts use placeholders for ADLS and database names. No secret values are stored in the repository.

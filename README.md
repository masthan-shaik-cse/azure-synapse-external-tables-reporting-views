# Azure Synapse External Tables and Reporting Views

## 1. Business Problem
Sales analysts need SQL-ready reporting views over files stored in a data lake. A fresher data engineer should understand how Synapse Serverless SQL can query ADLS files without loading them into a traditional database table first.

This is a learning portfolio project, not a real production deployment.

## 2. Project Objective
Create a Synapse Serverless SQL project that defines external data sources, external file formats, external tables, validation queries, and reporting-ready SQL views for Power BI basics.

## 3. Tech Stack
- Azure Synapse Analytics
- Serverless SQL Pool
- Spark Pool
- ADLS
- SQL
- Spark SQL
- PySpark
- CSV and Parquet
- Delta Lake concept
- Power BI basics
- GitHub and VS Code

## 4. Architecture
CSV files are generated locally and uploaded to ADLS. A Synapse Spark notebook can prepare Parquet files. Serverless SQL creates external data sources, file formats, external tables, and views for reporting.

## 5. Folder Structure
```text
synapse/serverless_sql/       Serverless SQL scripts
synapse/notebooks/            Synapse PySpark notebook source
data/sample/                  Synthetic sales analytics CSV files
data/expected_output/         Expected output notes
docs/                         Setup, runbook, data dictionary, and Power BI notes
scripts/                      Python standard library sample data generator
```

## 6. Dataset
The synthetic sales analytics dataset includes transactions, customers, products, and regions. It is intentionally small and safe to publish.

### Analytics Output Images & Artifacts
This section shows sample reporting outputs generated from the synthetic sales analytics data. These visuals represent the type of Power BI-ready insights that can be produced from Synapse Serverless SQL reporting views.

---

#### Synapse Daily Sales Summary Output
Shows sales movement by transaction date. This output maps to the reporting use case behind `vw_daily_sales_summary`.

<p align="center">
  <img src="docs/output_images/synapse-daily-sales-summary.png" alt="Synapse daily sales summary" width="900">
</p>

---

#### Synapse Region Sales Performance Output
Compares total sales by region. This helps demonstrate how external tables and SQL views can support regional sales analysis.

<p align="center">
  <img src="docs/output_images/synapse-region-sales-performance.png" alt="Synapse region sales performance" width="900">
</p>

---

#### Synapse Product Sales Performance Output
Ranks products by sales amount. This output represents a Power BI-friendly business view created from Synapse query results.

<p align="center">
  <img src="docs/output_images/synapse-product-sales-performance.png" alt="Synapse product sales performance" width="900">
</p>

## 7. Processing Flow
1. Generate local sample CSV files.
2. Upload files to ADLS.
3. Optionally run the Synapse Spark notebook to prepare Parquet outputs.
4. Run Serverless SQL scripts in numeric order.
5. Query reporting views and connect Power BI basics.

## 8. How to Run
Generate sample data:

```bash
python scripts/generate_sample_data.py
```

In Synapse Studio, run scripts from `synapse/serverless_sql/` in numeric order. Replace placeholders such as `<storage-account-name>`, `<container-name>`, and `<database-name>` with your lab values.

## 9. Data Quality Checks
- Row counts for every external table.
- Null checks for required IDs.
- Duplicate checks for transaction keys.
- Aggregation checks by date, region, and product.

## 10. Monitoring and Troubleshooting
Use Synapse query output, Serverless SQL error messages, and validation queries. Most issues come from incorrect ADLS paths, missing permissions, mismatched file formats, or changed CSV headers.

## 11. Key Learnings
- How Serverless SQL external tables work.
- How external file formats map lake files to SQL.
- How reporting views simplify Power BI consumption.
- Why path management and validation are important in lake reporting.

## 12. Future Improvements
- Partition Parquet files by sales date.
- Add more reporting views for returns and customer segments.
- Add Power BI dashboard screenshots after building a local report.
- Compare CSV and Parquet query behavior in Synapse.

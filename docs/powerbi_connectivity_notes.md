# Power BI Connectivity Notes

This repository does not include a `.pbix` file. After running the Synapse scripts, connect Power BI Desktop to Synapse Serverless SQL using the SQL endpoint from your workspace.

Suggested beginner workflow:

1. Open Power BI Desktop.
2. Choose Azure Synapse Analytics SQL as the source.
3. Enter the Serverless SQL endpoint.
4. Select reporting views such as `vw_powerbi_sales_model`.
5. Build simple visuals for daily sales, region performance, and product performance.

Do not commit credentials, connection secrets, or personal workspace screenshots that reveal private details.

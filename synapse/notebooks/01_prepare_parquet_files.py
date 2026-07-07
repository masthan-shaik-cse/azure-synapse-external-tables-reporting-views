# Synapse notebook source

# COMMAND ----------

from pyspark.sql.functions import col, current_timestamp, to_date, trim

raw_path = "abfss://<container-name>@<storage-account-name>.dfs.core.windows.net/sales/raw"
curated_path = "abfss://<container-name>@<storage-account-name>.dfs.core.windows.net/sales/curated"

# COMMAND ----------

sales_df = (
    spark.read.option("header", "true")
    .csv(f"{raw_path}/sales_transactions.csv")
    .select(
        trim(col("transaction_id")).alias("transaction_id"),
        to_date(col("transaction_date")).alias("transaction_date"),
        trim(col("customer_id")).alias("customer_id"),
        trim(col("product_id")).alias("product_id"),
        trim(col("region_id")).alias("region_id"),
        col("quantity").cast("int"),
        col("unit_price").cast("decimal(10,2)"),
        col("discount_amount").cast("decimal(10,2)"),
    )
    .withColumn("load_timestamp", current_timestamp())
)

customers_df = spark.read.option("header", "true").csv(f"{raw_path}/customers.csv")
products_df = spark.read.option("header", "true").csv(f"{raw_path}/products.csv")
regions_df = spark.read.option("header", "true").csv(f"{raw_path}/regions.csv")

# COMMAND ----------

sales_df.write.mode("overwrite").parquet(f"{curated_path}/sales_transactions")
customers_df.write.mode("overwrite").parquet(f"{curated_path}/customers")
products_df.write.mode("overwrite").parquet(f"{curated_path}/products")
regions_df.write.mode("overwrite").parquet(f"{curated_path}/regions")

# COMMAND ----------

sales_df.createOrReplaceTempView("tmp_sales_transactions")
spark.sql(
    """
    SELECT
        transaction_date,
        COUNT(*) AS transaction_count,
        SUM((quantity * unit_price) - discount_amount) AS net_sales_amount
    FROM tmp_sales_transactions
    GROUP BY transaction_date
    ORDER BY transaction_date
    """
).show()

USE [<database-name>];
GO

IF SCHEMA_ID('ext') IS NULL
    EXEC('CREATE SCHEMA ext');
GO

CREATE EXTERNAL TABLE ext.ext_sales_transactions (
    transaction_id VARCHAR(20),
    transaction_date DATE,
    customer_id VARCHAR(20),
    product_id VARCHAR(20),
    region_id VARCHAR(20),
    quantity INT,
    unit_price DECIMAL(10,2),
    discount_amount DECIMAL(10,2)
)
WITH (
    LOCATION = 'sales/raw/sales_transactions.csv',
    DATA_SOURCE = ds_adls_sales,
    FILE_FORMAT = ff_csv_with_header
);
GO

CREATE EXTERNAL TABLE ext.ext_customers (
    customer_id VARCHAR(20),
    customer_name VARCHAR(100),
    customer_segment VARCHAR(50)
)
WITH (
    LOCATION = 'sales/raw/customers.csv',
    DATA_SOURCE = ds_adls_sales,
    FILE_FORMAT = ff_csv_with_header
);
GO

CREATE EXTERNAL TABLE ext.ext_products (
    product_id VARCHAR(20),
    product_name VARCHAR(100),
    category VARCHAR(50)
)
WITH (
    LOCATION = 'sales/raw/products.csv',
    DATA_SOURCE = ds_adls_sales,
    FILE_FORMAT = ff_csv_with_header
);
GO

CREATE EXTERNAL TABLE ext.ext_regions (
    region_id VARCHAR(20),
    region_name VARCHAR(100),
    country VARCHAR(100)
)
WITH (
    LOCATION = 'sales/raw/regions.csv',
    DATA_SOURCE = ds_adls_sales,
    FILE_FORMAT = ff_csv_with_header
);
GO

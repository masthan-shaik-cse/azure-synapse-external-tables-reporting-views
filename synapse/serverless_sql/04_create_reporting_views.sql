USE [<database-name>];
GO

IF SCHEMA_ID('rpt') IS NULL
    EXEC('CREATE SCHEMA rpt');
GO

CREATE OR ALTER VIEW rpt.vw_daily_sales_summary AS
SELECT
    transaction_date,
    COUNT(*) AS transaction_count,
    SUM(quantity) AS total_quantity,
    SUM((quantity * unit_price) - discount_amount) AS net_sales_amount
FROM ext.ext_sales_transactions
GROUP BY transaction_date;
GO

CREATE OR ALTER VIEW rpt.vw_region_sales_performance AS
SELECT
    r.region_name,
    r.country,
    COUNT(*) AS transaction_count,
    SUM((s.quantity * s.unit_price) - s.discount_amount) AS net_sales_amount
FROM ext.ext_sales_transactions s
INNER JOIN ext.ext_regions r
    ON s.region_id = r.region_id
GROUP BY r.region_name, r.country;
GO

CREATE OR ALTER VIEW rpt.vw_product_sales_performance AS
SELECT
    p.product_id,
    p.product_name,
    p.category,
    SUM(s.quantity) AS units_sold,
    SUM((s.quantity * s.unit_price) - s.discount_amount) AS net_sales_amount
FROM ext.ext_sales_transactions s
INNER JOIN ext.ext_products p
    ON s.product_id = p.product_id
GROUP BY p.product_id, p.product_name, p.category;
GO

CREATE OR ALTER VIEW rpt.vw_customer_sales_summary AS
SELECT
    c.customer_id,
    c.customer_name,
    c.customer_segment,
    COUNT(DISTINCT s.transaction_id) AS transaction_count,
    SUM((s.quantity * s.unit_price) - s.discount_amount) AS net_sales_amount
FROM ext.ext_sales_transactions s
INNER JOIN ext.ext_customers c
    ON s.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name, c.customer_segment;
GO

CREATE OR ALTER VIEW rpt.vw_powerbi_sales_model AS
SELECT
    s.transaction_id,
    s.transaction_date,
    c.customer_name,
    c.customer_segment,
    p.product_name,
    p.category,
    r.region_name,
    r.country,
    s.quantity,
    s.unit_price,
    s.discount_amount,
    (s.quantity * s.unit_price) - s.discount_amount AS net_sales_amount
FROM ext.ext_sales_transactions s
INNER JOIN ext.ext_customers c ON s.customer_id = c.customer_id
INNER JOIN ext.ext_products p ON s.product_id = p.product_id
INNER JOIN ext.ext_regions r ON s.region_id = r.region_id;
GO

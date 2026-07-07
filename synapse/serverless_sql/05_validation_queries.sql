USE [<database-name>];
GO

-- Row counts
SELECT 'sales_transactions' AS table_name, COUNT(*) AS row_count FROM ext.ext_sales_transactions
UNION ALL
SELECT 'customers', COUNT(*) FROM ext.ext_customers
UNION ALL
SELECT 'products', COUNT(*) FROM ext.ext_products
UNION ALL
SELECT 'regions', COUNT(*) FROM ext.ext_regions;

-- Null checks
SELECT COUNT(*) AS null_transaction_id_count
FROM ext.ext_sales_transactions
WHERE transaction_id IS NULL;

-- Duplicate checks
SELECT transaction_id, COUNT(*) AS duplicate_count
FROM ext.ext_sales_transactions
GROUP BY transaction_id
HAVING COUNT(*) > 1;

-- Sample aggregation
SELECT TOP 10
    transaction_date,
    SUM((quantity * unit_price) - discount_amount) AS net_sales_amount
FROM ext.ext_sales_transactions
GROUP BY transaction_date
ORDER BY transaction_date;

-- Top products
SELECT TOP 5
    product_name,
    SUM(units_sold) AS units_sold,
    SUM(net_sales_amount) AS net_sales_amount
FROM rpt.vw_product_sales_performance
GROUP BY product_name
ORDER BY net_sales_amount DESC;

-- Region sales checks
SELECT *
FROM rpt.vw_region_sales_performance
ORDER BY net_sales_amount DESC;

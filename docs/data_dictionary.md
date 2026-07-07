# Data Dictionary

## sales_transactions.csv
| Column | Description |
| --- | --- |
| transaction_id | Synthetic sales transaction key |
| transaction_date | Sales date |
| customer_id | Customer key |
| product_id | Product key |
| region_id | Region key |
| quantity | Units sold |
| unit_price | Unit price |
| discount_amount | Discount amount |

## customers.csv
| Column | Description |
| --- | --- |
| customer_id | Customer key |
| customer_name | Synthetic customer name |
| customer_segment | Retail, Corporate, or Small Business |

## products.csv
| Column | Description |
| --- | --- |
| product_id | Product key |
| product_name | Product name |
| category | Product category |

## regions.csv
| Column | Description |
| --- | --- |
| region_id | Region key |
| region_name | Region name |
| country | Country name |

## Reporting Views
- `vw_daily_sales_summary`: daily sales totals.
- `vw_region_sales_performance`: sales by region.
- `vw_product_sales_performance`: sales by product.
- `vw_customer_sales_summary`: sales by customer.
- `vw_powerbi_sales_model`: flattened model for Power BI basics.

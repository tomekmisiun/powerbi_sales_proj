DROP VIEW IF EXISTS vw_sales_detail;

CREATE VIEW vw_sales_detail AS
SELECT
    fact_sales.transaction_id,
    fact_sales.date_key,
    dim_date.year,
    dim_date.quarter,
    dim_date.month,
    dim_date.month_name,

    fact_sales.customer_id,
    dim_customer.gender,
    dim_customer.age,

    dim_product.product_category,

    fact_sales.quantity,
    fact_sales.price_per_unit,
    fact_sales.total_amount

FROM fact_sales

JOIN dim_customer
    ON fact_sales.customer_id = dim_customer.customer_id

JOIN dim_product
    ON fact_sales.product_key = dim_product.product_key

JOIN dim_date
    ON fact_sales.date_key = dim_date.date_key;


DROP VIEW IF EXISTS vw_monthly_sales;

CREATE VIEW vw_monthly_sales AS
SELECT
    dim_date.year,
    dim_date.month,
    dim_date.month_name,

    SUM(fact_sales.total_amount) AS total_sales,
    SUM(fact_sales.quantity) AS total_quantity,
    COUNT(fact_sales.transaction_id) AS transaction_count,
    AVG(fact_sales.total_amount) AS average_transaction_value

FROM fact_sales

JOIN dim_date
    ON fact_sales.date_key = dim_date.date_key

GROUP BY
    dim_date.year,
    dim_date.month,
    dim_date.month_name;


DROP VIEW IF EXISTS vw_category_sales;

CREATE VIEW vw_category_sales AS
SELECT
    dim_product.product_category,

    SUM(fact_sales.total_amount) AS total_sales,
    SUM(fact_sales.quantity) AS total_quantity,
    COUNT(fact_sales.transaction_id) AS transaction_count,
    AVG(fact_sales.total_amount) AS average_transaction_value

FROM fact_sales

JOIN dim_product
    ON fact_sales.product_key = dim_product.product_key

GROUP BY
    dim_product.product_category;


DROP VIEW IF EXISTS vw_customer_sales;

CREATE VIEW vw_customer_sales AS
SELECT
    dim_customer.gender,

    COUNT(DISTINCT fact_sales.customer_id) AS customer_count,
    COUNT(fact_sales.transaction_id) AS transaction_count,
    SUM(fact_sales.quantity) AS total_quantity,
    SUM(fact_sales.total_amount) AS total_sales,
    AVG(fact_sales.total_amount) AS average_transaction_value

FROM fact_sales

JOIN dim_customer
    ON fact_sales.customer_id = dim_customer.customer_id

GROUP BY
    dim_customer.gender;
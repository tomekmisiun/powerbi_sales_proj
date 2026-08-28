DROP VIEW IF EXISTS vw_sales_detail;
DROP VIEW IF EXISTS vw_monthly_sales;
DROP VIEW IF EXISTS vw_category_sales;
DROP VIEW IF EXISTS vw_customer_sales;

DROP TABLE IF EXISTS fact_sales;
DROP TABLE IF EXISTS dim_customer;
DROP TABLE IF EXISTS dim_product;
DROP TABLE IF EXISTS dim_date;

CREATE TABLE dim_customer (
    customer_id VARCHAR(20) PRIMARY KEY,
    gender VARCHAR(10),
    age INTEGER
);


CREATE TABLE dim_product (
    product_key SERIAL PRIMARY KEY,
    product_category VARCHAR(100) UNIQUE NOT NULL
);


CREATE TABLE dim_date (
    date_key DATE PRIMARY KEY,
    year INTEGER,
    quarter INTEGER,
    month INTEGER,
    month_name VARCHAR(20),
    day INTEGER
);


CREATE TABLE fact_sales (
    transaction_id INTEGER PRIMARY KEY,

    customer_id VARCHAR(20),
    product_key INTEGER,
    date_key DATE,

    quantity INTEGER,
    price_per_unit NUMERIC(10, 2),
    total_amount NUMERIC(12, 2),

    FOREIGN KEY (customer_id)
        REFERENCES dim_customer(customer_id),

    FOREIGN KEY (product_key)
        REFERENCES dim_product(product_key),

    FOREIGN KEY (date_key)
        REFERENCES dim_date(date_key)
);


INSERT INTO dim_customer (
    customer_id,
    gender,
    age
)
SELECT DISTINCT
    customer_id,
    gender,
    age
FROM raw_sales;


INSERT INTO dim_product (
    product_category
)
SELECT DISTINCT
    product_category
FROM raw_sales;


INSERT INTO dim_date (
    date_key,
    year,
    quarter,
    month,
    month_name,
    day
)
SELECT
    calendar_date::DATE,
    EXTRACT(YEAR FROM calendar_date)::INTEGER,
    EXTRACT(QUARTER FROM calendar_date)::INTEGER,
    EXTRACT(MONTH FROM calendar_date)::INTEGER,
    TO_CHAR(calendar_date, 'FMMonth'),
    EXTRACT(DAY FROM calendar_date)::INTEGER
FROM generate_series(
    (SELECT MIN(transaction_date) FROM raw_sales),
    (SELECT MAX(transaction_date) FROM raw_sales),
    INTERVAL '1 day'
) AS calendar(calendar_date);


INSERT INTO fact_sales (
    transaction_id,
    customer_id,
    product_key,
    date_key,
    quantity,
    price_per_unit,
    total_amount
)
SELECT
    raw_sales.transaction_id,
    raw_sales.customer_id,
    dim_product.product_key,
    raw_sales.transaction_date,
    raw_sales.quantity,
    raw_sales.price_per_unit,
    raw_sales.total_amount
FROM raw_sales
JOIN dim_product
    ON raw_sales.product_category = dim_product.product_category;
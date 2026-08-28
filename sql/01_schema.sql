DROP TABLE IF EXISTS raw_sales;

CREATE TABLE raw_sales (
    transaction_id INTEGER,
    transaction_date DATE,
    customer_id VARCHAR(20),
    gender VARCHAR(10),
    age INTEGER,
    product_category VARCHAR(100),
    quantity INTEGER,
    price_per_unit NUMERIC(10, 2),
    total_amount NUMERIC(12, 2)
);
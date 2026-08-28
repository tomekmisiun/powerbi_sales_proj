TRUNCATE TABLE raw_sales;

COPY raw_sales (
    transaction_id,
    transaction_date,
    customer_id,
    gender,
    age,
    product_category,
    quantity,
    price_per_unit,
    total_amount
)
FROM '/data/retail_sales_dataset.csv'
WITH (
    FORMAT CSV,
    HEADER TRUE
);
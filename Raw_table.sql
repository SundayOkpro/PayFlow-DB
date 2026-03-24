---Creat table and import/insert csv file in the created table
CREATE TABLE raw_customer (
    customer_id VARCHAR(100) PRIMARY KEY,
    customer_unique_id VARCHAR(100),
    customer_zip_code_prefix VARCHAR(100),
    customer_city VARCHAR(100),
    customer_state VARCHAR(100)
);

CREATE TABLE raw_sellers (
    seller_id VARCHAR(100) PRIMARY KEY,
    seller_zip_code_prefix VARCHAR(100),
    seller_city VARCHAR(100),
    seller_state VARCHAR(100)
);

CREATE TABLE raw_orders (
    order_id VARCHAR(50) PRIMARY KEY,
    customer_id VARCHAR(50),
    order_status VARCHAR(50),
    order_purchase_timestamp TIMESTAMP,
    order_approved_at TIMESTAMP,
    order_delivered_carrier_date TIMESTAMP,
    order_delivered_customer_date TIMESTAMP,
    order_estimated_delivery_date TIMESTAMP
);

CREATE TABLE raw_order_item (
    order_id VARCHAR(100),
    order_item_id INT,
    product_id VARCHAR(100),
    seller_id VARCHAR(100),
    shipping_limit_date TIMESTAMP,
    price DECIMAL(10,2),
    freight_value DECIMAL(10,2),
    PRIMARY KEY (order_id, order_item_id)
);

CREATE TABLE raw_order_payment (
    order_id VARCHAR(100),
    payment_sequential VARCHAR(100),
    payment_type VARCHAR(100),
    payment_installments INT,
    payment_value DECIMAL(6,2)
);
SELECT COUNT(*) FROM raw_customer;


--- Creat Final Analytics Table

-- Customers Table
CREATE TABLE customers (
    cus_id SERIAL PRIMARY KEY,
    cus_name VARCHAR(100),
    cus_country VARCHAR(100),
    cus_email VARCHAR(100)
);

-- Merchants Table
CREATE TABLE merchants (
    mar_id SERIAL PRIMARY KEY,
    mar_business_name VARCHAR(100),
    mar_category VARCHAR(100),
    mar_country VARCHAR(100)
);

-- Transactions Table
CREATE TABLE transactions (
    trans_id SERIAL PRIMARY KEY,
    cus_id INT NOT NULL,
    mar_id INT NOT NULL,
    trans_amount DECIMAL(10,2),
    trans_status VARCHAR (20)
    trans_timestamp TIMESTAMP,
    FOREIGN KEY (cus_id) REFERENCES customers(cus_id),
    FOREIGN KEY (mar_id) REFERENCES merchants(mar_id)
);


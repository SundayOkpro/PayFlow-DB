- Customers Table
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
    trans_timestamp TIMESTAMP);
    
--- Copy and Insert data into analytics tables 
INSERT INTO customers (cus_id, cus_name, cus_country, cus_email)
SELECT 
    ROW_NUMBER() OVER (ORDER BY customer_id) AS cus_id,
    customer_id AS cus_name,
    'Brazil' AS cus_country,
    CONCAT(customer_id, '@payflow.com') AS cus_email
FROM (SELECT DISTINCT customer_id From raw_customer);
---
INSERT INTO merchants (mar_id, mar_business_name, mar_category, mar_country)
SELECT
	 ROW_NUMBER() OVER (ORDER BY seller_id) AS mar_id,
    seller_id AS mar_business_name,
    'E-commerce' AS mar_category,
    'Brazil' AS mar_country
FROM (SELECT DISTINCT seller_id FROM raw_sellers) ;

---
INSERT INTO transactions (cus_id, mar_id, trans_amount, trans_status, trans_timestamp)
SELECT 
    DENSE_RANK() OVER (ORDER BY ro.customer_id) AS cus_id,
    DENSE_RANK() OVER (ORDER BY roi.seller_id) AS mar_id,
    roi.price AS trans_amount,
    ro.order_status AS trans_status,
    ro.order_purchase_timestamp AS trans_timestamp
FROM raw_orders ro 
INNER JOIN raw_order_item roi 
    ON ro.order_id = roi.order_id
LEFT JOIN raw_order_payment rop 
    ON ro.order_id = rop.order_id
WHERE  rop.payment_sequential IS NULL 
	   OR rop.payment_sequential =1

ORDER BY ro.order_purchase_timestamp, ro.order_id, rop.payment_sequential;
SELECT *FROM transactions



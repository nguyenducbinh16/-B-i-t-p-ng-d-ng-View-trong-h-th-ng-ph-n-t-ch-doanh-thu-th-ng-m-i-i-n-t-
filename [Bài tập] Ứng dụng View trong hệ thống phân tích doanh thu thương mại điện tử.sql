CREATE TABLE customer (
customer_id SERIAL PRIMARY KEY,
full_name VARCHAR(100),
region VARCHAR(50)
);
CREATE TABLE orders (
order_id SERIAL PRIMARY KEY,
customer_id INT REFERENCES customer(customer_id),
total_amount DECIMAL (10,2),
order_date DATE,
status VARCHAR(20)
);
CREATE TABLE product (
product_id SERIAL PRIMARY KEY,
name VARCHAR(100),
price DECIMAL(10,2),
category VARCHAR(50)
);
CREATE TABLE order_detail (
order_id INT REFERENCES orders (order_id),
product_id INT REFERENCES product (product_id),
quantity INT
);

CREATE VIEW v_revenue_by_region AS
SELECT c.region, SUM(o.total_amount) AS total_revenue
FROM customer c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.region;

CREATE MATERIALIZED VIEW mv_monthly_sales AS
SELECT DATE_TRUNC('month', order_date) AS month, SUM(total_amount) AS monthly_revenue FROM orders
GROUP BY DATE_TRUNC('month', order_date);









CREATE TABLE sales (
    order_id VARCHAR(20) PRIMARY KEY,
    order_date DATE,
    customer_id VARCHAR(20),
    product_category VARCHAR(50),
    region VARCHAR(50),
    quantity INT,
    unit_price DECIMAL(10,2),
    profit DECIMAL(10,2)
);
SELECT * FROM sales;
CREATE TABLE sales_data (
invoice_id VARCHAR(20) PRIMARY KEY,
branch VARCHAR(20),
city VARCHAR(20),
customer_type VARCHAR(20),
gender VARCHAR(20),
product_line VARCHAR(20),
unit_price INT,
quantity INT,
tax_5% INT,
total DECIMAL(10,2),
dates DATE,
times TIME,
payment VARCHAR(20),
cogs DECIMAL(10,2),
gross_margin_per DECIMAL(10,2),
gross_income DECIMAL(10,2),
rating DECIMAL(10,2)
);
SELECT * FROM sales_data;

CREATE TABLE sales_data (
invoice_id VARCHAR(20) PRIMARY KEY,
branch VARCHAR(20),
city VARCHAR(20),
customer_type VARCHAR(20),
gender VARCHAR(20),
product_line VARCHAR(50),
unit_price DECIMAL(10,2),
quantity INT,
tax_5_percent DECIMAL(10,2),
total DECIMAL(10,2),
dates DATE,
times TIME,
payment VARCHAR(20),
cogs DECIMAL(10,2),
gross_margin_per DECIMAL(10,2),
gross_income DECIMAL(10,2),
rating DECIMAL(10,2)
);
SELECT COUNT(DISTINCT customer_type) AS total_customer_types
FROM sales_data;

SELECT COUNT(*) AS total_transactions
FROM sales_data;

SELECT 
    DATE_FORMAT(dates, '%Y-%m') AS MONTH,
    SUM(total) AS total_revenue
FROM sales_data
GROUP BY MONTH
ORDER BY MONTH;

SELECT 
    product_line,
    SUM(gross_income) AS total_profit
FROM sales_data
GROUP BY product_line
ORDER BY total_profit DESC;

SELECT 
    SUM(total) / COUNT(DISTINCT invoice_id) AS average_order_value
FROM sales_data;

SELECT 
    invoice_id,
    total
FROM sales_data
ORDER BY total DESC
LIMIT 10;

SELECT 
    customer_type,
    COUNT(*) AS total_orders
FROM sales_data
GROUP BY customer_type;

SELECT 
    product_line,
    SUM(gross_income) AS total_profit,
    RANK() OVER (ORDER BY SUM(gross_income) DESC) AS profit_rank
FROM sales_data
GROUP BY product_line;

SELECT 
    DATE_FORMAT(dates, '%Y-%m') AS MONTH,
    SUM(total) AS monthly_revenue,
    SUM(SUM(total)) OVER (
        ORDER BY DATE_FORMAT(dates, '%Y-%m')
    ) AS running_total_revenue
FROM sales_data
GROUP BY MONTH
ORDER BY MONTH;


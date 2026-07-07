
-- total records 
SELECT COUNT(*) AS total_orders 
FROM sales;

-- distinct customers 
SELECT COUNT(DISTINCT customer_id) AS total_customers
FROM sales;

-- distinct products 
SELECT COUNT(DISTINCT product_id) AS total_products
FROM sales;

-- categories 
SELECT DISTINCT category 
FROM sales;

-- sub-categories 
SELECT DISTINCT sub_category 
FROM sales;

-- regions 
SELECT DISTINCT region 
FROM sales;

-- ship modes 
SELECT DISTINCT ship_mode 
FROM sales;

-- date range 
SELECT 
MIN(order_date) AS first_order,
MAX(order_date) AS last_order
FROM sales;

-- checking missing sales 
SELECT * 
FROM sales 
WHERE sales is NULL;

-- checking missing profit 
SELECT * 
FROM sales 
WHERE profit is NULL;

-- checking missing customer ids
SELECT * 
FROM sales 
WHERE customer_id IS NULL;

-- checking negative sales 
SELECT * 
FROM sales 
WHERE sales < 0;

-- checking negative quantity 
SELECT * 
FROM sales 
WHERE quantity < 0;

-- loss-making transactions 
-- negative profit is not an error 
-- it simply means the company lost money on those orders
SELECT *
FROM sales 
WHERE profit < 0;





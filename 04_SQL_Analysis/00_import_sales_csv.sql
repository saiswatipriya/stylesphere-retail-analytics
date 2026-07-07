
-- verifying the fashion sales clean csv file import 
SELECT * FROM sales LIMIT 5;


-- counting the records 
SELECT COUNT(*) AS total_rows FROM sales;


-- viewing the table schema 
PRAGMA table_info(sales);
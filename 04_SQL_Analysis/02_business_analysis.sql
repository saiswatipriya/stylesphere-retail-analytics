
-- Q1 
SELECT
    ROUND(SUM(sales), 2) AS total_sales
FROM sales;

-- Q2 
SELECT
    ROUND(SUM(profit),2) AS total_profit
FROM sales;

-- Q3 
SELECT
    COUNT(order_id) AS total_orders
FROM sales;

-- Q4 
SELECT
    SUM(quantity) AS total_quantity_sold
FROM sales;

-- Q5 
SELECT
    ROUND(AVG(sales),2) AS average_order_value
FROM sales;

-- Q6
SELECT
    ROUND(
        (SUM(profit) / SUM(sales)) * 100,
        2
    ) AS profit_margin_percentage
FROM sales;

-- Q7 
SELECT
    category AS Category,
    ROUND(SUM(sales), 2) AS Total_Sales
FROM sales
GROUP BY category
ORDER BY Total_Sales DESC;

-- Q8 
SELECT
    category AS Category,
    ROUND(SUM(profit), 2) AS Total_Profit
FROM sales
GROUP BY category
ORDER BY Total_Profit DESC;

-- Q9 
SELECT
    sub_category AS Sub_Category,
    ROUND(SUM(sales), 2) AS Total_Sales
FROM sales
GROUP BY sub_category
ORDER BY Total_Sales DESC;

-- Q10 
SELECT
    sub_category AS Sub_Category,
    ROUND(SUM(profit), 2) AS Total_Profit
FROM sales
GROUP BY sub_category
ORDER BY Total_Profit ASC;

-- Q11 
SELECT
    product_id AS Product_ID,
    sub_category,
    SUM(quantity) AS Total_Quantity_Sold
FROM sales
GROUP BY product_id
ORDER BY Total_Quantity_Sold DESC
LIMIT 10;

-- Q12 
SELECT
    category AS Category,
    ROUND(SUM(sales), 2) AS Total_Sales,
    ROUND(SUM(profit), 2) AS Total_Profit,
    ROUND(
        (SUM(profit) / SUM(sales)) * 100,
        2
    ) AS Profit_Margin_Percentage
FROM sales
GROUP BY category
ORDER BY Profit_Margin_Percentage DESC;

-- Q13 
SELECT
    customer_id AS Customer_ID,
    ROUND(SUM(sales),2) AS Total_Sales
FROM sales
GROUP BY customer_id
ORDER BY Total_Sales DESC
LIMIT 10;

-- Q14 
SELECT
    customer_id AS Customer_ID,
    ROUND(SUM(profit),2) AS Total_Profit
FROM sales
GROUP BY customer_id
ORDER BY Total_Profit DESC
LIMIT 10;

-- Q15
SELECT
    ROUND(AVG(Customer_Total),2) AS Average_Customer_Spending
FROM (
    SELECT
        customer_id,
        SUM(sales) AS Customer_Total
    FROM sales
    GROUP BY customer_id
);

-- Q16 
SELECT
    ship_mode AS Shipping_Mode,
    COUNT(*) AS Number_of_Orders
FROM sales
GROUP BY ship_mode
ORDER BY Number_of_Orders DESC;

-- Q17 
SELECT
    customer_id AS Customer_ID,
    SUM(quantity) AS Total_Items_Purchased
FROM sales
GROUP BY customer_id
ORDER BY Total_Items_Purchased DESC
LIMIT 10;

-- Q18 
SELECT
    region AS Region,
    ROUND(SUM(sales),2) AS Total_Sales
FROM sales
GROUP BY region
ORDER BY Total_Sales DESC;

-- Q19 
SELECT
    region AS Region,
    ROUND(SUM(profit),2) AS Total_Profit
FROM sales
GROUP BY region
ORDER BY Total_Profit DESC;

-- Q20 
SELECT
    region AS Region,
    ROUND(SUM(sales),2) AS Total_Sales,
    ROUND(
        (SUM(sales) * 100.0) /
        (SELECT SUM(sales) FROM sales),
        2
    ) AS Sales_Contribution_Percentage
FROM sales
GROUP BY region
ORDER BY Total_Sales DESC;

-- Q21 
SELECT
    region AS Region,
    ROUND(SUM(profit),2) AS Total_Profit,
    ROUND(
        (SUM(profit) * 100.0) /
        (SELECT SUM(profit) FROM sales),
        2
    ) AS Profit_Contribution_Percentage
FROM sales
GROUP BY region
ORDER BY Total_Profit DESC;

-- Q22 
SELECT
    region AS Region,
    ROUND(AVG(sales),2) AS Average_Order_Value
FROM sales
GROUP BY region
ORDER BY Average_Order_Value DESC;

-- 
SELECT DISTINCT discount
FROM sales
ORDER BY discount;

SELECT
    MIN(discount),
    MAX(discount)
FROM sales;

-- Q23 
SELECT
    discount AS Discount,
    COUNT(*) AS Number_of_Orders,
    ROUND(AVG(profit),2) AS Average_Profit,
    ROUND(SUM(profit),2) AS Total_Profit
FROM sales
GROUP BY discount
ORDER BY discount;

-- Q24 
SELECT
    category AS Category,
    ROUND(AVG(discount),2) AS Average_Discount
FROM sales
GROUP BY category
ORDER BY Average_Discount DESC;

-- Q25 
SELECT
    discount AS Discount,
    ROUND(AVG(profit),2) AS Average_Profit,
    ROUND(AVG(sales),2) AS Average_Sales
FROM sales
GROUP BY discount
ORDER BY discount;

-- Q26
SELECT
    order_id,
    customer_id,
    category,
    sub_category,
    sales,
    discount,
    profit
FROM sales
WHERE profit < 0
ORDER BY profit ASC;

-- Q27
SELECT
    discount AS Discount,
    ROUND(SUM(sales),2) AS Total_Sales,
    ROUND(SUM(profit),2) AS Total_Profit,
    ROUND(
        (SUM(profit) / SUM(sales)) * 100,
        2
    ) AS Profit_Margin_Percentage
FROM sales
GROUP BY discount
ORDER BY discount;

-- 
SELECT
    order_date
FROM sales
LIMIT 10;

-- Q28 
SELECT
    month_number,
    month_name,
    ROUND(SUM(sales), 2) AS Total_Sales
FROM sales
GROUP BY month_number, month_name
ORDER BY Total_Sales DESC;

-- Q29 
SELECT
    month_number,
    month_name,
    ROUND(SUM(profit), 2) AS Total_Profit
FROM sales
GROUP BY month_number, month_name
ORDER BY Total_Profit DESC;

-- Q30 
SELECT
    quarter,
    ROUND(SUM(sales), 2) AS Total_Sales,
    ROUND(SUM(profit), 2) AS Total_Profit
FROM sales
GROUP BY quarter
ORDER BY quarter;

-- Q31 
SELECT
    month_number,
    month_name,
    ROUND(SUM(sales), 2) AS Total_Sales,
    ROUND(SUM(profit), 2) AS Total_Profit
FROM sales
GROUP BY month_number, month_name
ORDER BY month_number;

-- Q32
SELECT
    month_number,
    month_name,
    ROUND(AVG(sales), 2) AS Average_Order_Value
FROM sales
GROUP BY month_number, month_name
ORDER BY Average_Order_Value DESC;

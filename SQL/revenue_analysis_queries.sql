DROP TABLE superstore;
CREATE TABLE superstore (
    order_id VARCHAR(50),
    order_date TEXT,
    ship_date TEXT,
    customer_id VARCHAR(50),
    customer_name VARCHAR(100),
    segment VARCHAR(50),
    region VARCHAR(50),
    category VARCHAR(50),
    sub_category VARCHAR(50),
    sales NUMERIC(12,2),
    quantity INT,
    discount NUMERIC(5,2),
    profit NUMERIC(12,2)
);
TRUNCATE TABLE superstore;

SELECT COUNT(*) FROM superstore;

SELECT 
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    ROUND((SUM(profit)/SUM(sales))*100,2) AS profit_margin_percent
FROM superstore;

SELECT 
    category,
    ROUND((SUM(profit)/SUM(sales))*100,2) AS profit_margin_percent
FROM superstore
GROUP BY category
ORDER BY profit_margin_percent ASC;

SELECT 
    category,
    sub_category,
    SUM(profit) AS total_profit,
    ROUND((SUM(profit)/SUM(sales))*100,2) AS profit_margin_percent
FROM superstore
GROUP BY category, sub_category
ORDER BY profit_margin_percent ASC
LIMIT 10;

SELECT 
    CASE 
        WHEN discount = 0 THEN 'No Discount'
        WHEN discount <= 0.2 THEN 'Low'
        WHEN discount <= 0.4 THEN 'Medium'
        ELSE 'High'
    END AS discount_level,
    COUNT(*) AS total_orders,
    ROUND(AVG(profit),2) AS avg_profit
FROM superstore
GROUP BY discount_level
ORDER BY avg_profit;

SELECT 
    COUNT(*) AS total_orders,
    SUM(CASE WHEN profit < 0 THEN 1 ELSE 0 END) AS loss_orders,
    ROUND(
        SUM(CASE WHEN profit < 0 THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS loss_percentage
FROM superstore;

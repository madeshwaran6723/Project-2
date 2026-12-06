create database starbucks_str;
use starbucks_str;
select* from starbucks;

CREATE TABLE IF NOT EXISTS starbucks_retail_sales_eda (
    Transaction_ID VARCHAR(30) PRIMARY KEY,
    Date DATE NOT NULL,
    Month VARCHAR(10) NOT NULL,
    Quarter VARCHAR(5) NOT NULL,
    Day_of_Week VARCHAR(15) NOT NULL,
    Day_Type VARCHAR(15) NOT NULL,
    Hour_of_Day INT NOT NULL,
    City_State VARCHAR(50) NOT NULL,
    Retail_Store_Area VARCHAR(100) NOT NULL,
    Retail_Store_Format VARCHAR(60) NOT NULL,
    Sales_Channel VARCHAR(60) NOT NULL,
    Payment_Mode VARCHAR(50) NOT NULL,
    Retail_Category VARCHAR(80) NOT NULL,
    SKU_Item_Name VARCHAR(100) NOT NULL,
    Size_Pack VARCHAR(40) NOT NULL,
    Units_Sold INT NOT NULL,
    Unit_Price_INR DECIMAL(10, 2) NOT NULL,
    Discount_Pct DECIMAL(6, 4) NOT NULL,
    Gross_Sales_INR DECIMAL(12, 2) NOT NULL,
    Net_Sales_INR DECIMAL(12, 2) NOT NULL,
    COGS_INR DECIMAL(12, 2) NOT NULL,
    Gross_Profit_INR DECIMAL(12, 2) NOT NULL,
    Gross_Margin_Pct DECIMAL(6, 4) NOT NULL,
    Rewards_Member VARCHAR(10) NOT NULL,
    Promo_Used VARCHAR(10) NOT NULL,
    Promo_Discovery_Channel VARCHAR(60) NOT NULL,
    Customer_Gender VARCHAR(40) NOT NULL,
    Age_Group VARCHAR(40) NOT NULL,
    Annual_Income_INR VARCHAR(40) NOT NULL,
    Visit_Frequency VARCHAR(40) NOT NULL,
    Rating_Product_Quality_1_5 INT NOT NULL,
    Rating_Checkout_Speed_1_5 INT NOT NULL,
    Rating_Price_Value_1_5 INT NOT NULL,
    Rating_Store_Merchandising_1_5 INT NOT NULL,
    Overall_CSAT_1_5 INT NOT NULL,
    NPS_Score_0_10 INT NOT NULL,
    Will_Continue_Buying VARCHAR(20) NOT NULL
);

## Drop Column
CREATE TABLE table_name (
    id INT PRIMARY KEY,
    column_name VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

SHOW DATABASES;
SHOW TABLES FROM starbucks_str;
USE starbucks; 
SHOW TABLES;
DESCRIBE starbucks_retail_sales; 
use starbucks_str;

TRUNCATE TABLE starbucks_retail_sales;

SELECT COUNT(*) AS total_rows FROM starbucks_retail_sales;

USE starbucks_india_eda;

-- Rank store areas by Net Sales within each city
SELECT 
    'City_State',
    'Retail_Store_Area',
    ROUND(SUM('Net_Sales_INR'), 2) AS 'total_net_sales',
    RANK() OVER (
        PARTITION BY 'City_State' 
        ORDER BY SUM('Net_Sales_INR') DESC
    ) AS 'city_sales_rank'
FROM starbucks_retail_sales
GROUP BY 'City_State', 'Retail_Store_Area'
ORDER BY 'City_State', 'city_sales_rank';

-- Category revenue share (%) of overall Net Sales
SELECT 
    'Retail_Category',
    ROUND(SUM('Net_Sales_INR'), 2) AS 'category_net_sales',
    ROUND(
        SUM('Net_Sales_INR') * 100.0 / SUM(SUM('Net_Sales_INR')) OVER (), 
        2
    ) AS 'pct_of_total_sales'
FROM starbucks_retail_sales
GROUP BY 'Retail_Category'
ORDER BY 'category_net_sales' DESC;

##  Promo vs. Non-Promo Impact on Margin & CSAT
WITH promo_summary AS (
    SELECT 
        'Promo_Used',
        COUNT(*) AS 'order_count',
        ROUND(AVG('Discount_Pct') * 100, 2) AS 'avg_discount_pct',
        ROUND(AVG('Net_Sales_INR'), 2) AS 'avg_net_sales',
        ROUND(AVG('Gross_Profit_INR'), 2) AS 'avg_gross_profit',
        ROUND(AVG('Gross_Margin_Pct') * 100, 2) AS 'avg_margin_pct',
        ROUND(AVG('Overall_CSAT_1_5'), 2) AS 'avg_csat',
        ROUND(AVG('NPS_Score_0_10'), 2) AS 'avg_nps'
    FROM starbucks_retail_sales
    GROUP BY 'Promo_Used'
)
SELECT *
FROM promo_summary
ORDER BY 'Promo_Used' DESC;

## Experience Drivers: Ratings vs. Retention
SELECT 
    'Will_Continue_Buying',
    COUNT(*) AS 'responses',
    ROUND(AVG('Rating_Product_Quality_1_5'), 2) AS 'avg_product_quality',
    ROUND(AVG('Rating_Checkout_Speed_1_5'), 2) AS 'avg_checkout_speed',
    ROUND(AVG('Rating_Price_Value_1_5'), 2) AS 'avg_price_value',
    ROUND(AVG('Rating_Store_Merchandising_1_5'), 2) AS 'avg_merchandising',
    ROUND(AVG('Overall_CSAT_1_5'), 2) AS 'avg_overall_csat',
    ROUND(AVG('NPS_Score_0_10'), 2) AS 'avg_nps'
FROM starbucks_retail_sales
GROUP BY 'Will_Continue_Buying'
ORDER BY 'avg_overall_csat DESC';

## Monthly Running Total
SELECT 
    `Month`,
    ROUND(SUM('Net_Sales_INR'), 2) AS 'monthly_net_sales',
    ROUND(
        SUM(SUM('Net_Sales_INR')) OVER (ORDER BY `Month`), 
        2
    ) AS 'cumulative_net_sales'
FROM starbucks_retail_sales
GROUP BY `Month`
ORDER BY `Month`;

## WHERE + GROUP BY + HAVING + ORDER BY Together
USE starbucks_india_eda;

SELECT 
    'City_State',
    'Retail_Category',
    COUNT(*) AS 'order_count',
    SUM('Units_Sold') AS 'total_units',
    ROUND(SUM('Net_Sales_INR'), 2) AS 'total_net_sales',
    ROUND(AVG('Overall_CSAT_1_5'), 2) AS 'avg_csat'
FROM starbucks_retail_sales
WHERE 'Day_Type' = 'Weekday'
  AND 'Net_Sales_INR' >= 300
GROUP BY 'City_State', 'Retail_Category'
HAVING 'order_count' >= 5
   AND 'avg_csat' >= 3.5
ORDER BY 'total_net_sales' DESC, 'avg_csat DESC';

##INNER JOIN (Only cities present in BOTH starbucks_retail_sales and city_sales_targets)
SELECT 
    's.City_State',
    ROUND(SUM('s.Net_Sales_INR'), 2) AS 'actual_net_sales',
    't.Target_Net_Sales_INR',
    ROUND(SUM('s.Net_Sales_INR') - 't.Target_Net_Sales_INR', 2) AS 'variance_inr'
FROM starbucks_retail_sales AS s
INNER JOIN city_sales_targets AS t
    ON 's.City_State' ='t.City_State'
GROUP BY 's.City_State', 't.Target_Net_Sales_INR'
ORDER BY 'actual_net_sales' DESC;

## LEFT JOIN (All cities from starbucks_retail_sales, keeping NULL where no target exists)
SELECT 
    's.City_State',
    ROUND(SUM('s.Net_Sales_INR'), 2) AS 'actual_net_sales',
    't.Target_Net_Sales_INR',
    CASE 
        WHEN 't.Target_Net_Sales_INR' IS NULL THEN 'No Target Set'
        WHEN SUM('s.Net_Sales_INR') >= 't.Target_Net_Sales_INR' THEN 'Target Met'
        ELSE 'Below Target'
    END AS 'target_status'
FROM starbucks_retail_sales AS s
LEFT JOIN city_sales_targets AS t
    ON 's.City_State' = 't.City_State'
GROUP BY 's.City_State', 't.Target_Net_Sales_INR'
ORDER BY 'actual_net_sales' DESC;

## UNION (and UNION ALL)
-- Combine top 5 highest Net Sales orders and top 5 highest Discount orders
(
    SELECT 
        'Transaction_ID',
        'City_State',
        'SKU_Item_Name',
        'Net_Sales_INR',
        'Discount_Pct',
        'Top Net Sales' AS 'highlight_group'
    FROM starbucks_retail_sales
    ORDER BY 'Net_Sales_INR' DESC
    LIMIT 5
)
UNION ALL
(
    SELECT 
        'Transaction_ID',
        'City_State',
        'SKU_Item_Name',
        'Net_Sales_INR',
        'Discount_Pct',
        'Top Discount' AS 'highlight_group'
    FROM starbucks_retail_sales
    ORDER BY 'Discount_Pct' DESC, 'Net_Sales_INR' DESC
    LIMIT 5
)
ORDER BY 'highlight_group', 'Net_Sales_INR' DESC;


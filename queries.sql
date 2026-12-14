-- Active: 1797275197850@@127.0.0.1@3306
SELECT name
FROM sqlite_master
WHERE type='tables';


SELECT * FROM orders LIMIT 100;
--1a. KPIs: total sales, total profit, margin, orders, customers
SELECT ROUND(SUM(sales),2) AS total_sales,
       ROUND(SUM(profit),2) AS total_profit,
       ROUND(100.0*SUM(profit)/SUM(sales),2) AS overall_margin_pct,
       COUNT(*) AS orders,
       COUNT(DISTINCT "customer_name") AS customers
FROM orders;

-- 1b. Category share of sales
SELECT category, ROUND(SUM(sales),2) AS sales, ROUND(SUM(profit),2) AS profit,
       ROUND(100.0*SUM(sales)/(SELECT SUM(sales) FROM orders),1) AS pct_share
FROM orders GROUP BY category ORDER BY sales DESC;

-- 1c. Sales trend over time (monthly)
SELECT strftime('%Y-%m', "order_date") AS month, COUNT(*) AS orders,
       ROUND(SUM(sales),2) AS sales, ROUND(SUM(profit),2) AS profit
FROM orders GROUP BY month ORDER BY month;

-- 1d. Region performance (note: North has only 1 order -> data quality flag)
SELECT region, COUNT(*) AS orders, ROUND(SUM(sales),2) AS sales, ROUND(SUM(profit),2) AS profit
FROM orders GROUP BY region ORDER BY sales DESC;


-- 2a. Top sub-categories by sales and profit
SELECT "sub_category", ROUND(SUM(sales),2) AS sales, ROUND(SUM(profit),2) AS profit,
       ROUND(100.0*SUM(profit)/SUM(sales),1) AS margin_pct
FROM orders GROUP BY "sub_category" ORDER BY sales DESC;

-- 2b. High sales but low profit (above-average sales, below-average margin)
WITH agg AS (
  SELECT "sub_category", SUM(sales) AS s, SUM(profit) AS p
  FROM orders GROUP BY "sub_category")
SELECT "sub_category", ROUND(s,2) AS sales, ROUND(p,2) AS profit, ROUND(100.0*p/s,1) AS margin_pct
FROM agg
WHERE s > (SELECT AVG(s) FROM agg)
  AND 100.0*p/s < (SELECT 100.0*SUM(profit)/SUM(sales) FROM orders)
ORDER BY s DESC;

-- Profit and discount
-- 3a. Discount banding vs profit (is discount eating margin?)
SELECT CASE WHEN discount < 0.15 THEN '1: <15%'
            WHEN discount < 0.25 THEN '2: 15-25%'
            WHEN discount < 0.32 THEN '3: 25-32%'
            ELSE '4: 32%+' END AS discount_band,
       COUNT(*) AS orders, ROUND(SUM(sales),2) AS sales,
       ROUND(SUM(profit),2) AS profit,
       ROUND(100.0*SUM(profit)/SUM(sales),1) AS margin_pct
FROM orders GROUP BY discount_band ORDER BY discount_band;

-- 3b. Highest-profit category x region combos
SELECT category, region, ROUND(SUM(profit),2) AS profit
FROM orders GROUP BY category, region ORDER BY profit DESC LIMIT 10;

-- Geographic performance
-- 4a. Top cities by sales
SELECT city, COUNT(*) AS orders, ROUND(SUM(sales),2) AS sales,
       ROUND(SUM(profit),2) AS profit,
       ROUND(100.0*SUM(profit)/SUM(sales),1) AS margin_pct
FROM orders GROUP BY city ORDER BY sales DESC LIMIT 10;

-- 4b. High-sales but low-margin cities (fix-or-focus list)
WITH agg AS (
  SELECT city, SUM(sales) AS s, SUM(profit) AS p
  FROM orders GROUP BY city)
SELECT city, ROUND(s,2) AS sales, ROUND(p,2) AS profit, ROUND(100.0*p/s,1) AS margin_pct
FROM agg
WHERE s > (SELECT AVG(s) FROM agg)
  AND 100.0*p/s < (SELECT 100.0*SUM(profit)/SUM(sales) FROM orders)
ORDER BY s DESC;


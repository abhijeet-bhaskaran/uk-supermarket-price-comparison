-- UK Supermarket Price Comparison — core queries
-- Table: supermarket_prices
-- Columns: supermarket, category, product_name, price
-- Dataset: Kaggle "Time Series UK Supermarket Data" (declanmcalinden, Apache 2.0),
-- 9,529,242 daily scraped shelf prices, 9 Jan - 13 Apr 2024
-- Source: https://www.kaggle.com/datasets/declanmcalinden/time-series-uk-supermarket-data

-- 1. Median shelf price by supermarket
SELECT
    supermarket,
    COUNT(*) AS price_records,
    COUNT(DISTINCT product_name) AS products,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY price) AS median_price
FROM supermarket_prices
GROUP BY supermarket
ORDER BY median_price;

-- 2. Median price by supermarket & category
SELECT
    supermarket,
    category,
    COUNT(*) AS price_records,
    COUNT(DISTINCT product_name) AS products,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY price) AS median_price
FROM supermarket_prices
GROUP BY supermarket, category
ORDER BY category, median_price;

-- 3. Tesco vs Sainsbury's head-to-head basket (identical products only)
-- One median price per product per supermarket, joined on the normalised name,
-- so both baskets contain exactly the same 1,576 products.
-- Result: Tesco £7,367.27 vs Sainsbury's £7,512.54 — Tesco cheaper by £145.27.
WITH med AS (
    SELECT
        supermarket,
        LOWER(TRIM(product_name)) AS product_key,
        PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY price) AS median_price
    FROM supermarket_prices
    GROUP BY supermarket, LOWER(TRIM(product_name))
)
SELECT
    COUNT(*) AS shared_products,
    SUM(t.median_price) AS tesco_basket,
    SUM(s.median_price) AS sainsburys_basket
FROM med t
JOIN med s ON s.product_key = t.product_key
WHERE t.supermarket = 'Tesco'
  AND s.supermarket = 'Sainsbury''s';

-- 4. How many products are actually comparable? Identical names at 2+ supermarkets
-- Result: 4,508 names at 2+ supermarkets, 179 at 3+, none at all five.
WITH med AS (
    SELECT
        LOWER(TRIM(product_name)) AS product_key,
        COUNT(DISTINCT supermarket) AS supermarkets
    FROM supermarket_prices
    GROUP BY LOWER(TRIM(product_name))
)
SELECT
    supermarkets,
    COUNT(*) AS product_names
FROM med
GROUP BY supermarkets
ORDER BY supermarkets;

-- 5. Weekly median price trend (template — substitute your date column name)
-- Use weekly medians, not daily: Tesco is missing 14 Jan entirely and its
-- 15 Jan file holds roughly double a normal day, so single-day glitches
-- must not be allowed to move the trend.
-- Replace <scrape_date> with the date column name from your downloaded CSVs.
SELECT
    supermarket,
    DATE_TRUNC('week', <scrape_date>) AS week_start,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY price) AS median_price
FROM supermarket_prices
GROUP BY supermarket, week_start
ORDER BY week_start, supermarket;

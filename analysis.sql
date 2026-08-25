-- ============================================================
-- E-COMMERCE SALES AND PROFITABILITY ANALYSIS
-- ============================================================


-- How many customers are in the database? 5000

SELECT COUNT(*) 
FROM customers;


-- How many products are available? 200

SELECT COUNT(*) 
FROM products;


-- How many orders have been placed? 25000

SELECT COUNT(*) 
FROM orders;


-- Average shipping cost: $3.52

SELECT ROUND(AVG(shipping_cost), 2) AS avg_shipping_cost
FROM orders;



-- ============================================================
-- GEOGRAPHIC ANALYSIS
-- ============================================================


-- Provinces that bring the most profit:
-- 1) Ontario: $2,625,998
-- 2) Quebec: $1,369,313
-- 3) British Columbia: $1,010,263

SELECT 
    regions.region_id,
    regions.province, 
    ROUND(
        SUM(
            (order_items.unit_price * (1 - order_items.discount) - products.cost)
            * order_items.quantity
        ), 0
    ) AS profit
FROM regions 
LEFT JOIN customers 
    ON customers.region_id = regions.region_id
LEFT JOIN orders 
    ON customers.customer_id = orders.customer_id
LEFT JOIN order_items 
    ON order_items.order_id = orders.order_id
LEFT JOIN products 
    ON products.product_id = order_items.product_id
WHERE orders.order_status = 'Completed'
GROUP BY regions.region_id, regions.province
ORDER BY profit DESC
LIMIT 3;


-- Provinces with the most units sold:
-- 1) Ontario: 48,299 units
-- 2) Quebec: 24,888 units
-- 3) British Columbia: 18,670 units

SELECT 
    regions.region_id,
    regions.province,
    SUM(order_items.quantity) AS units_sold
FROM regions
LEFT JOIN customers 
    ON customers.region_id = regions.region_id
LEFT JOIN orders 
    ON orders.customer_id = customers.customer_id
LEFT JOIN order_items 
    ON order_items.order_id = orders.order_id
WHERE orders.order_status = 'Completed'
GROUP BY regions.region_id, regions.province
ORDER BY units_sold DESC;



-- ============================================================
-- PRODUCT ANALYSIS
-- ============================================================


-- Products with the most units sold:
-- 1) Product 35: EchoWave Plus Smart Home 135 - 5,025 units
-- 2) Product 31: NovaTech Everyday Audio 131 - 3,597 units
-- 3) Product 88: DeskLine Essential Office Chairs 188 - 3,212 units

SELECT 
    products.product_id,
    products.product_name,
    SUM(order_items.quantity) AS units_sold
FROM products
JOIN order_items 
    ON products.product_id = order_items.product_id
JOIN orders 
    ON orders.order_id = order_items.order_id
WHERE orders.order_status = 'Completed'
GROUP BY products.product_id, products.product_name
ORDER BY units_sold DESC;


-- Products with the least units sold:
-- 1) Product 125: Avenue Plus Jeans 225 - 33 units
-- 2) Product 176: Summit Flex Fitness 276 - 43 units
-- 3) Product 41: HomeNest Premium Home Decor 141 - 46 units

SELECT 
    products.product_id,
    products.product_name,
    SUM(order_items.quantity) AS units_sold
FROM products
JOIN order_items 
    ON products.product_id = order_items.product_id
JOIN orders 
    ON orders.order_id = order_items.order_id
WHERE orders.order_status = 'Completed'
GROUP BY products.product_id, products.product_name
ORDER BY units_sold ASC;


-- Products with the highest average profit per unit sold:
-- 1) Product 100: TaskFlow Essential Office Chairs 200 - $180.83
-- 2) Product 15: CoreLink Premium Monitors 115 - $171.62
-- 3) Product 69: MapleLiving Lite Small Appliances 169 - $161.23

SELECT 
    products.product_id,
    products.product_name,
    ROUND(
        SUM(
            (order_items.unit_price * (1 - order_items.discount) - products.cost)
            * order_items.quantity
        )
        / SUM(order_items.quantity), 2
    ) AS avg_profit
FROM products
JOIN order_items 
    ON order_items.product_id = products.product_id
JOIN orders 
    ON orders.order_id = order_items.order_id
WHERE orders.order_status = 'Completed'
GROUP BY products.product_id, products.product_name
ORDER BY avg_profit DESC;



-- ============================================================
-- CUSTOMER ANALYSIS
-- ============================================================


-- Customers that bought the most units:
-- 1) Customer 3803: 556 units
-- 2) Customer 3135: 553 units
-- 3) Customer 4621: 490 units

SELECT 
    customers.customer_id, 
    customers.first_name,
    customers.last_name, 
    SUM(order_items.quantity) AS units_sold
FROM customers
JOIN orders 
    ON orders.customer_id = customers.customer_id
JOIN order_items 
    ON order_items.order_id = orders.order_id
WHERE orders.order_status = 'Completed'
GROUP BY customers.customer_id, customers.first_name, customers.last_name
ORDER BY units_sold DESC;



-- ============================================================
-- CATEGORY ANALYSIS
-- ============================================================


-- Categories that bring the most profit:
-- 1) Office: $2,233,644
-- 2) Electronics: $1,740,543
-- 3) Home & Kitchen: $960,399
--
-- Beauty & Personal Care brings the least profit: $177,968

SELECT 
    products.category,
    ROUND(
        SUM(
            (order_items.unit_price * (1 - order_items.discount) - products.cost)
            * order_items.quantity
        ), 0
    ) AS category_profit
FROM products
JOIN order_items 
    ON products.product_id = order_items.product_id
JOIN orders 
    ON orders.order_id = order_items.order_id
WHERE orders.order_status = 'Completed'
GROUP BY products.category
ORDER BY category_profit DESC;



-- ============================================================
-- CUSTOMER SEGMENT ANALYSIS
-- ============================================================


-- Customer segments that bring the most profit:
-- 1) Consumer: $2,441,716
-- 2) Business: $2,120,051
-- 3) Corporate: $1,901,030
--
-- $105,674 in profit comes from customers with an unknown customer segment.

SELECT 
    customers.customer_segment,
    ROUND(
        SUM(
            (order_items.unit_price * (1 - order_items.discount) - products.cost)
            * order_items.quantity
        ), 0
    ) AS segment_profit
FROM customers
JOIN orders 
    ON orders.customer_id = customers.customer_id
JOIN order_items 
    ON order_items.order_id = orders.order_id
JOIN products 
    ON products.product_id = order_items.product_id
WHERE orders.order_status = 'Completed'
GROUP BY customers.customer_segment
ORDER BY segment_profit DESC;



-- ============================================================
-- DEEPER INVESTIGATION
-- ============================================================


-- So far, we know that Ontario brings the most profit ($2,625,998)
-- and has the most units sold (48,299).
--
-- Product 35 has the most units sold (5,025 units).
-- Product 125 has the least units sold (33 units).
--
-- Product 100 brings the highest average profit per unit ($180.83).
--
-- Customer 3803 bought the most completed units (556 units).
--
-- We will now investigate whether Product 35's high demand is also
-- accompanied by a strong profit margin.



-- ============================================================
-- PRODUCT 35 PROFITABILITY
-- ============================================================


-- Compare Product 35 with other products that also have very high demand.

WITH product_analysis AS (
    SELECT 
        products.product_id,
        products.product_name,
        products.cost,
        SUM(order_items.quantity) AS units_sold,
        
        SUM(
            (order_items.unit_price * (1 - order_items.discount) - products.cost)
            * order_items.quantity
        ) AS total_profit,
        
        SUM(
            order_items.unit_price * (1 - order_items.discount)
            * order_items.quantity
        ) AS total_revenue,
        
        SUM(
            products.cost * order_items.quantity
        ) AS total_cost
        
    FROM products
    JOIN order_items 
        ON order_items.product_id = products.product_id
    JOIN orders 
        ON orders.order_id = order_items.order_id
    WHERE products.product_id IN (35, 31, 88, 102)
        AND orders.order_status = 'Completed'
    GROUP BY products.product_id, products.product_name, products.cost
)

SELECT
    product_id,
    product_name,
    units_sold,
    ROUND(total_profit / units_sold, 2) AS avg_profit,
    ROUND(total_profit / total_cost * 100, 2) AS markup_on_cost,
    ROUND(total_profit / total_revenue * 100, 2) AS profit_margin
FROM product_analysis
ORDER BY units_sold DESC;


-- Product 35 generates approximately $14.00 in average profit per unit,
-- representing a 38.78% markup on cost and a 27.94% profit margin.
--
-- Its profit margin is approximately 8.5 to 12.7 percentage points lower
-- than the other highest-demand products in this comparison.
--
-- This suggests an opportunity to improve profitability.
-- Management should investigate whether a modest price increase,
-- reduced discounting, or lower sourcing costs could improve Product 35's
-- profit margin without materially reducing its high sales volume.



-- ============================================================
-- HIGH-PROFIT PRODUCTS AND SALES VOLUME
-- ============================================================


-- The products with the highest average profit per unit are:
-- Product 100, Product 15, and Product 69.
--
-- We will compare their sales volume with the average units sold
-- across all products.

SELECT 
    products.product_id, 
    products.product_name,
    SUM(order_items.quantity) AS units_sold
FROM products
JOIN order_items 
    ON order_items.product_id = products.product_id
JOIN orders 
    ON orders.order_id = order_items.order_id
WHERE products.product_id IN (100, 15, 69)
    AND orders.order_status = 'Completed'
GROUP BY products.product_id, products.product_name;


-- This query tells us the average units sold across all products:

WITH product_analysis AS ( 
    SELECT
        products.product_id,
        SUM(order_items.quantity) AS units_sold 
    FROM products 
    JOIN order_items 
        ON order_items.product_id = products.product_id
    JOIN orders
        ON orders.order_id = order_items.order_id
    WHERE orders.order_status = 'Completed'
    GROUP BY products.product_id
)

SELECT
    ROUND(AVG(units_sold), 0) AS avg_units_sold
FROM product_analysis;


-- The average product sells approximately 604 units.
--
-- Product 100 has 1,122 units sold, which is well above average.
-- Product 15 has 618 units sold, which is approximately average.
-- Product 69 has only 117 units sold, which is substantially below average.
--
-- Product 69 generates very high average profit per unit while having
-- relatively low sales volume. This makes it a potential opportunity
-- for further investigation.
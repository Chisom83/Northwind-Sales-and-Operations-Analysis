/*
PROJECT: Northwind Trading Company
SECTION: Shipping and Operational Performance
QUESTIONS: 30–36
TOOL: PostgreSQL
*/
-- Q30: How many orders does each shipping company handle?
SELECT
    s.shipper_id,
    s.company_name,
    COUNT(o.order_id) AS total_orders
FROM shipper AS s
INNER JOIN orders AS o
    ON s.shipper_id = o.shipper_id
GROUP BY
    s.shipper_id,
    s.company_name
ORDER BY total_orders DESC;

-- Q31: Which orders were shipped after their required dates, and how many days late were they?
SELECT
    order_id,
    order_date,
    required_date,
    shipped_date,
    shipped_date - required_date AS days_late
FROM orders
WHERE shipped_date > required_date
ORDER BY days_late DESC;

-- Q32: What percentage of orders were shipped late compared to their required dates?
SELECT
    COUNT(*) AS total_orders,
    COUNT(
        CASE
            WHEN shipped_date > required_date THEN 1
        END
    ) AS late_orders,
    ROUND(
        (
            COUNT(CASE WHEN shipped_date > required_date THEN 1 END)::NUMERIC
            / NULLIF(COUNT(*), 0)
        ) * 100,
        2
    ) AS late_shipping_percentage
FROM orders;

-- Q33: What is the average number of days between order placement and shipment?
SELECT
    COUNT(shipped_date) AS total_shipped_orders,
    ROUND(
        AVG(shipped_date - order_date)::NUMERIC,
        2
    ) AS avg_days_to_ship
FROM orders
WHERE shipped_date IS NOT NULL;

-- Q34: Which shipping company has the highest late shipment rate?
SELECT
    s.shipper_id,
    s.company_name,
    COUNT(o.order_id) AS total_orders,
    COUNT(
        CASE
            WHEN o.shipped_date > o.required_date THEN 1
        END
    ) AS late_orders,
    ROUND(
        (
            COUNT(CASE WHEN o.shipped_date > o.required_date THEN 1 END)::NUMERIC
            / NULLIF(COUNT(o.order_id), 0)
        ) * 100,
        2
    ) AS late_shipping_percentage
FROM shipper AS s
INNER JOIN orders AS o
    ON s.shipper_id = o.shipper_id
GROUP BY
    s.shipper_id,
    s.company_name
ORDER BY late_shipping_percentage DESC;

-- Q35: Which orders have the highest freight costs?
SELECT
    order_id,
    customer_id,
    order_date,
    shipper_id,
    freight
FROM orders
ORDER BY freight DESC
LIMIT 10;

-- Q36: What is the average freight cost charged by each shipping company?
SELECT
    s.shipper_id,
    s.company_name,
    COUNT(o.order_id) AS total_orders,
    ROUND(SUM(o.freight)::NUMERIC, 2) AS total_freight_cost,
    ROUND(AVG(o.freight)::NUMERIC, 2) AS avg_freight_cost
FROM shipper AS s
INNER JOIN orders AS o
    ON s.shipper_id = o.shipper_id
GROUP BY
    s.shipper_id,
    s.company_name
ORDER BY avg_freight_cost DESC;
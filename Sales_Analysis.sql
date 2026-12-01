USE ali_sales_practice;

-- 1. Preview first 10 orders
SELECT *
FROM orders
ORDER BY order_id
LIMIT 10;

-- 2. Count orders by status
SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status;

-- 3. Total sales from completed orders
SELECT
    SUM(oi.quantity * oi.unit_price_pkr) AS total_sales_pkr
FROM orders AS o
JOIN order_items AS oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'Completed';

-- 4. Monthly sales from completed orders
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
    SUM(oi.quantity * oi.unit_price_pkr) AS monthly_sales_pkr
FROM orders AS o
JOIN order_items AS oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'Completed'
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY sales_month;

-- 5. Top 5 products by completed sales
SELECT
    p.product_name,
    SUM(oi.quantity) AS units_sold,
    SUM(oi.quantity * oi.unit_price_pkr) AS sales_pkr
FROM orders AS o
JOIN order_items AS oi
    ON o.order_id = oi.order_id
JOIN products AS p
    ON oi.product_id = p.product_id
WHERE o.order_status = 'Completed'
GROUP BY p.product_id, p.product_name
ORDER BY sales_pkr DESC
LIMIT 5;
-- 6. Top 5 customers by completed-order spending
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT o.order_id) AS completed_orders,
    SUM(oi.quantity * oi.unit_price_pkr) AS total_spent_pkr
FROM customers AS c
JOIN orders AS o
    ON c.customer_id = o.customer_id
JOIN order_items AS oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'Completed'
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent_pkr DESC, c.customer_id
LIMIT 5;
-- 7. Average order value for completed orders
SELECT
    COUNT(DISTINCT o.order_id) AS completed_orders,
    SUM(oi.quantity * oi.unit_price_pkr) AS total_sales_pkr,
    ROUND(
        SUM(oi.quantity * oi.unit_price_pkr)
        / COUNT(DISTINCT o.order_id),
        2
    ) AS average_order_value_pkr
FROM orders AS o
JOIN order_items AS oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'Completed';

-- 8. Completed sales by customer city
SELECT
    c.city,
    COUNT(DISTINCT o.order_id) AS completed_orders,
    SUM(oi.quantity * oi.unit_price_pkr) AS sales_pkr
FROM customers AS c
JOIN orders AS o
    ON c.customer_id = o.customer_id
JOIN order_items AS oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'Completed'
GROUP BY c.city
ORDER BY sales_pkr DESC;

-- 9. Customers with no orders of any status
SELECT
    c.customer_id,
    c.customer_name,
    c.city
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL
ORDER BY c.customer_id;

-- 10. Products with no completed sales
SELECT
    p.product_id,
    p.product_name,
    p.category
FROM products AS p
WHERE NOT EXISTS (
    SELECT 1
    FROM order_items AS oi
    JOIN orders AS o
        ON oi.order_id = o.order_id
    WHERE oi.product_id = p.product_id
      AND o.order_status = 'Completed'
)
ORDER BY p.product_id;

-- 11. Cancelled orders as a percentage of all orders
SELECT
    COUNT(*) AS total_orders,
    SUM(
        CASE WHEN order_status = 'Cancelled' THEN 1 ELSE 0 END
    ) AS cancelled_orders,
    ROUND(
        100.0 * SUM(
            CASE WHEN order_status = 'Cancelled' THEN 1 ELSE 0 END
        ) / COUNT(*),
        2
    ) AS cancellation_rate_pct
FROM orders;
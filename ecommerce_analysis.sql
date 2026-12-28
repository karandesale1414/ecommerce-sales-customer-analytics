EXPLAIN ANALYZE
SELECT
    o.order_status,
    COUNT(*) AS total_orders
FROM ecommerce.orders o
JOIN ecommerce.order_items oi
    ON o.order_id = oi.order_id
GROUP BY o.order_status;
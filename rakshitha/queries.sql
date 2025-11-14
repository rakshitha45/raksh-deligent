-- Detailed order join query
SELECT
    c.name AS customer_name,
    p.name AS product_name,
    oi.quantity,
    CAST(p.price AS REAL) AS price,
    CAST(o.total_amount AS REAL) AS total_amount,
    pay.payment_method,
    pay.payment_status
FROM customers AS c
INNER JOIN orders AS o ON c.customer_id = o.customer_id
INNER JOIN order_items AS oi ON o.order_id = oi.order_id
INNER JOIN products AS p ON oi.product_id = p.product_id
INNER JOIN payments AS pay ON o.order_id = pay.order_id;

-- Persisted view for the detailed order summary
CREATE VIEW IF NOT EXISTS order_summary AS
SELECT
    c.name AS customer_name,
    p.name AS product_name,
    oi.quantity,
    CAST(p.price AS REAL) AS price,
    CAST(o.total_amount AS REAL) AS total_amount,
    pay.payment_method,
    pay.payment_status
FROM customers AS c
INNER JOIN orders AS o ON c.customer_id = o.customer_id
INNER JOIN order_items AS oi ON o.order_id = oi.order_id
INNER JOIN products AS p ON oi.product_id = p.product_id
INNER JOIN payments AS pay ON o.order_id = pay.order_id;

-- Top 5 highest spending customers
SELECT
    c.name AS customer_name,
    SUM(CAST(o.total_amount AS REAL)) AS total_spent
FROM customers AS c
JOIN orders AS o ON c.customer_id = o.customer_id
GROUP BY c.customer_id
ORDER BY total_spent DESC
LIMIT 5;

-- Most sold product by quantity
SELECT
    p.name AS product_name,
    SUM(oi.quantity) AS total_quantity_sold
FROM products AS p
JOIN order_items AS oi ON p.product_id = oi.product_id
GROUP BY p.product_id
ORDER BY total_quantity_sold DESC
LIMIT 1;

-- Revenue by product category
SELECT
    p.category,
    SUM(oi.quantity * CAST(p.price AS REAL)) AS revenue
FROM products AS p
JOIN order_items AS oi ON p.product_id = oi.product_id
GROUP BY p.category
ORDER BY revenue DESC;

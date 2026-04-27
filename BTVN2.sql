USE BTTH1;

SELECT p.product_name, p.category, p.price, p.stock
FROM products p
WHERE category = 'Drink'
AND price BETWEEN 10000 AND 50000
AND stock > 0;

SELECT c.full_name, c.phone, c.address, c.customer_type
FROM customers c
WHERE full_name LIKE 'Nguyen%'
OR address = 'HN';

SELECT
o.order_id,
o.order_date,
o.order_status,
c.full_name
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
ORDER BY o.order_date DESC;

SELECT
c.full_name,
o.order_date,
p.product_name,
od.quantity,
p.price AS unit_price
FROM order_details od
JOIN orders o
ON od.order_id = o.order_id
JOIN customers c
ON o.customer_id = c.customer_id
JOIN products p
ON od.product_id = p.product_id;

SELECT c.full_name, c.phone, c.address, c.customer_type
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

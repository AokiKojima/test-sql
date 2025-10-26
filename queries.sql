-- Сумма товаров по клиентам
SELECT 
    c.name AS client_name,
    SUM(oi.quantity * p.price) AS total_amount
FROM clients c
JOIN orders o ON c.id = o.client_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
GROUP BY c.id, c.name;

-- Количество дочерних категорий
SELECT 
    parent.name AS category_name,
    COUNT(child.id) AS children_count
FROM categories parent
LEFT JOIN categories child ON child.parent_id = parent.id
GROUP BY parent.id, parent.name
ORDER BY parent.id;
SELECT 
    p.product_name,
    t.total_revenue
FROM 
    products p
JOIN 
    (
        SELECT 
            product_id, 
            SUM(total_price) AS total_revenue
        FROM orders
        GROUP BY product_id
    ) t ON p.product_id = t.product_id
WHERE 
    t.total_revenue = (
        SELECT MAX(total_revenue)
        FROM (
            SELECT SUM(total_price) AS total_revenue
            FROM orders
            GROUP BY product_id
        ) sub
    );
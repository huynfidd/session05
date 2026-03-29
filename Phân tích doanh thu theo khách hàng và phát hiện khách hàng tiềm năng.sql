//tổng doanh thu > 2000
SELECT 
    c.customer_name,
    SUM(o.total_price) AS total_revenue,
    COUNT(o.order_id) AS order_count
FROM 
    customers c
JOIN 
    orders o ON c.customer_id = o.customer_id
GROUP BY 
    c.customer_name
HAVING 
    SUM(o.total_price) > 2000
ORDER BY 
    total_revenue DESC;
//Khách hàng có doanh thu lớn hơn mức trung bình
SELECT 
    c.customer_name,
    SUM(o.total_price) AS total_revenue
FROM 
    customers c
JOIN 
    orders o ON c.customer_id = o.customer_id
GROUP BY 
    c.customer_name
HAVING 
    SUM(o.total_price) > (
        SELECT AVG(total_revenue) FROM (
            SELECT SUM(total_price) AS total_revenue
            FROM orders
            GROUP BY customer_id
        ) AS avg_sub
    )
ORDER BY 
    total_revenue DESC;
//Tổng doanh thu theo thành phố và lọc thành phố có doanh thu cao nhất
SELECT 
    c.city,
    SUM(o.total_price) AS city_revenue
FROM 
    customers c
JOIN 
    orders o ON c.customer_id = o.customer_id
GROUP BY 
    c.city
HAVING 
    SUM(o.total_price) = (
        SELECT MAX(city_total) FROM (
            SELECT SUM(o2.total_price) AS city_total
            FROM customers c2
            JOIN orders o2 ON c2.customer_id = o2.customer_id
            GROUP BY c2.city
        ) sub
    );
//Hiển thị chi tiết: tên khách hàng, thành phố, tổng sản phẩm mua, tổng chi tiêu
SELECT 
    c.customer_name,
    c.city,
    SUM(oi.quantity) AS total_products,
    SUM(oi.quantity * oi.price) AS total_spent
FROM 
    customers c
INNER JOIN 
    orders o ON c.customer_id = o.customer_id
INNER JOIN 
    order_items oi ON o.order_id = oi.order_id
GROUP BY 
    c.customer_name, c.city
ORDER BY 
    total_spent DESC;
//Liệt kê tất cả đơn hàng với ALIAS
SELECT 
    c.customer_name AS customer_name,
    o.order_date AS order_date,
    o.total_amount AS total_amount
FROM 
    customers c
JOIN 
    orders o ON c.customer_id = o.customer_id
ORDER BY 
    o.order_date;
//Các thông tin tổng hợp
SELECT
    SUM(total_amount) AS total_revenue,
    AVG(total_amount) AS avg_order_value,
    MAX(total_amount) AS max_order,
    MIN(total_amount) AS min_order,
    COUNT(order_id) AS total_orders
FROM 
    orders;
//Tổng doanh thu theo từng thành phố
SELECT
    c.city AS city,
    SUM(o.total_amount) AS city_revenue
FROM 
    customers c
JOIN 
    orders o ON c.customer_id = o.customer_id
GROUP BY 
    c.city
HAVING 
    SUM(o.total_amount) > 10000
ORDER BY 
    city_revenue DESC;
//Liệt kê tất cả sản phẩm đã bán với JOIN 3 bảng
SELECT
    c.customer_name AS customer_name,
    o.order_date AS order_date,
    oi.product_name AS product_name,
    oi.quantity AS quantity,
    oi.price AS price
FROM 
    customers c
INNER JOIN 
    orders o ON c.customer_id = o.customer_id
INNER JOIN 
    order_items oi ON o.order_id = oi.order_id
ORDER BY 
    o.order_date;
//Tìm tên khách hàng có tổng doanh thu cao nhất
SELECT 
    c.customer_name,
    SUM(o.total_amount) AS total_spent
FROM 
    customers c
JOIN 
    orders o ON c.customer_id = o.customer_id
GROUP BY 
    c.customer_name
HAVING 
    SUM(o.total_amount) = (
        SELECT MAX(total_spent) FROM (
            SELECT SUM(o2.total_amount) AS total_spent
            FROM customers c2
            JOIN orders o2 ON c2.customer_id = o2.customer_id
            GROUP BY c2.customer_id
        ) AS sub
    );
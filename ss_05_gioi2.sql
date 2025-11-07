ALTER TABLE orders
ADD COLUMN total_amount numeric(10,2);
CREATE TABLE products (
                          product_id SERIAL PRIMARY KEY,
                          product_name VARCHAR(100),
                          category VARCHAR(50),
                          price DECIMAL(10,2)
);
INSERT INTO products (product_id, product_name, category, price) VALUES
(1, 'Laptop Dell', 'Electronics', 1500),
(2, 'IPhone 15', 'Electronics', 1000),
(3, 'Bàn học gỗ', 'Furniture', 500),
(4, 'Ghế xoay', 'Furniture', 800);


--1.ALIAS:Hiển thị danh sách tất cả các đơn hàng với các cột:
--Tên khách (customer_name)
--Ngày đặt hàng (order_date)
--Tổng tiền (total_amount)
select c.customer_name as "Tên Khách",
       o.order_date  as "Ngày đặt hàng",
       o.total_amount as "Tổng Tiền"
from customers c join orders o on c.customer_id = o.customer_id
--Aggregate Functions:
--Tính các thông tin tổng hợp:
--Tổng doanh thu (SUM(total_amount))
--Trung bình giá trị đơn hàng (AVG(total_amount))
--Đơn hàng lớn nhất (MAX(total_amount))
--Đơn hàng nhỏ nhất (MIN(total_amount))
--Số lượng đơn hàng (COUNT(order_id))
select
    sum(total_amount) as "Tổng Doanh Thu",
    avg(total_amount) as "Trung Bình Giá Trị",
    max(total_amount) as "Đơn Hàng Lớn Nhất",
    min(total_amount) as "Đơn Hàng Nhỏ Nhất",
    count(order_id) as "Số Lượng Đơn Hang"
from orders;
--3. GROUP BY / HAVING:
--Tính tổng doanh thu theo từng thành phố
--chỉ hiển thị những thành phố có tổng doanh thu lớn hơn 10.000
SELECT
    c.city AS "Thành phố",
    SUM(o.total_amount) AS "Tổng doanh thu"
FROM customers c
         JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.city
HAVING SUM(o.total_amount) > 10000;
--4. JOIN:
--Liệt kê tất cả các sản phẩm đã bán, kèm:
--Tên khách hàng
--Ngày đặt hàng
--Số lượng và giá
--(JOIN 3 bảng customers, orders, order_items)
SELECT
    c.customer_name AS "Tên khách hàng",
    o.order_date AS "Ngày đặt hàng",
    p.product_name AS "Sản phẩm",
    oi.quantity AS "Số lượng",
    oi.price AS "Giá"
FROM customers c
         JOIN orders o ON c.customer_id = o.customer_id
         JOIN order_items oi ON o.order_id = oi.order_id
         JOIN products p ON oi.product_id = p.product_id;
--5. Subquery:
--Tìm tên khách hàng có tổng doanh thu cao nhất.
--Gợi ý: Dùng SUM(total_amount) trong subquery để tìm MAX
SELECT c.customer_name, SUM(o.total_amount) AS total_revenue
FROM customers c
         JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_name
HAVING SUM(o.total_amount) = (
    SELECT MAX(customer_total)
    FROM (
             SELECT SUM(total_amount) AS customer_total
             FROM orders
             GROUP BY customer_id
         ) AS sub
);
--6.UNION và INTERSECT:
--Dùng UNION để hiển thị danh sách tất cả thành phố có khách hàng hoặc có đơn hàng
--Dùng INTERSECT để hiển thị các thành phố vừa có khách hàng vừa có đơn hàng
SELECT city FROM customers
UNION
SELECT city FROM customers;



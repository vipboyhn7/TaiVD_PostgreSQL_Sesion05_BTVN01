CREATE DATABASE session05;

CREATE SCHEMA BTVN01;

CREATE TABLE products
(
    product_id   SERIAL PRIMARY KEY,
    product_name VARCHAR(100),
    category     VARCHAR(100)
);

CREATE TABLE orders
(
    order_id    SERIAL PRIMARY KEY,
    quantity    INT,
    total_price NUMERIC(10, 2),
    product_id  INT,
    CONSTRAINT products_orders FOREIGN KEY (product_id) REFERENCES products (product_id)
);

insert into products(product_name, category)
values ('Laptop Dell', 'Electronics'),
       ('Iphone 15', 'Electronics'),
       ('Bàn học gỗ', 'Furniture'),
       ('Ghế xoay', 'Furniture');

insert into orders(quantity, total_price, product_id)
values (2, 2200, 1),
       (3, 3300, 2),
       (5, 2500, 3),
       (4, 1600, 4),
       (1, 1100, 1);



-- 1.Viết truy vấn hiển thị tổng doanh thu (SUM(total_price)) và số lượng sản phẩm bán được (SUM(quantity)) cho từng nhóm danh mục (category)
-- Đặt bí danh cột như sau:
-- total_sales cho tổng doanh thu
-- total_quantity cho tổng số lượng
select p.category,
       sum(o.total_price) as total_price,
       sum(o.quantity)    as total_quanity
from products p
         join orders o on p.product_id = o.order_id
group by p.category;

--2. Chỉ hiển thị những nhóm có tổng doanh thu lớn hơn 2000
select p.category,
       sum(o.total_price) as total_price,
       sum(o.quantity)    as total_quanity
from products p
         join orders o on p.product_id = o.order_id
group by p.category
having sum(o.total_price) > 2000;

--3. Sắp xếp kết quả theo tổng doanh thu giảm dần
select p.category,
       sum(o.total_price) as total_price,
       sum(o.quantity)    as total_quanity
from products p
         join orders o on p.product_id = o.order_id
group by p.category
having sum(o.total_price) > 2000
order by total_price desc;

select *
from btvn01.orders;
select *
from btvn01.products;
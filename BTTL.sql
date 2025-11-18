CREATE DATABASE CTGR;
USE CTGR;
CREATE TABLE categories(
catalog_id int primary key auto_increment,
catalog_names varchar(150) not null unique,
catalog_descriptions text,
catalag_status bit default(1)
);


create table product(
product_id char(5) primary key,
product_name varchar(200) not null unique,
product_price float not null check(product_price>0),
product_title text,
catalog_id int,
foreign key (catalog_id) REFERENCES categories(catalog_id),
catalog_status bit default(1)
);

INSERT INTO categories(catalog_names,catalog_descriptions, catalag_status)
VALUES ( 'Máy tính','Máy tính xách tay','1'),
('Máy tính','Máy tính bàn','1'),
('Máy tính','Máy tính bảng','1'),
('Máy tính','Máy tính cầm tay','1'),
('Máy tính','Máy tính cao cấp','1');

INSERT INTO product (product_id, product_names, product_price, product_title, catalog_id)
VALUES
('P002', 'Sản phẩm B', 15000, 'Mô tả sản phẩm B', 2),
('P003', 'Sản phẩm C', 50000, 'Mô tả sản phẩm C', 3),
('P004', 'Sản phẩm D', 20000, 'Mô tả sản phẩm D', 4),
('P004', 'Sản phẩm E', 120000, 'Mô tả sản phẩm E',51),
('P006', 'Sản phẩm F', 90000, 'Mô tả sản phẩm F', 6);
select *
from product
where product_price between 10000 and 100000;
select * 
from product 
Where catalog_id in(1,3,5);
select *
from product
where product_names like '%Sản%';
select max(product_price), min(product_price), avg(product_price) as prd
from product;
select count (product_id) as SL
from product;
select *
from product
order by product DESC
limit 3;


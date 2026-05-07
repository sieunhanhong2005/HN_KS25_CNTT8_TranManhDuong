CREATE DATABASE ShopManager;
USE ShopManager;
CREATE TABLE Categories (
	category_id int primary key auto_increment,
    category_name varchar(100) not null unique
);
CREATE TABLE Products (
	product_id int primary key auto_increment,
    product_name varchar(100) not null unique,
    price decimal(10,2) not null check(price > 0),
    stock int check(stock >= 0),
    category_id int,
    foreign key(category_id) references Categories(category_id)
);
INSERT INTO Categories(category_name)
VALUES 
('Dien tu'),
('Thoi trang');
INSERT INTO Products(product_name,price,stock,category_id)
VALUES
('iPhone 15','25000000','10',1),
('Samsung S23','20000000','5',1),
('Áo sơ mi nam','500000','50',2),
('Giày thể thao','1200000','20',2);
UPDATE Products
SET price = '26000000'
WHERE product_id = 1;
UPDATE Products
SET stock = stock + 10
WHERE category_id = 1;
DELETE FROM Products
WHERE product_id = 4;
DELETE FROM Products
WHERE price < 1000000;
SELECT * 
FROM Products;
SELECT a.category_id, a.category_name
FROM Categories as a;
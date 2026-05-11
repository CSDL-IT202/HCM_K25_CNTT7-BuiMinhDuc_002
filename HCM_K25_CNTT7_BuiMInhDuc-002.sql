CREATE DATABASE customers;

CREATE TABLE category(
	category_id VARCHAR(10) PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    descripiton TEXT
);

CREATE TABLE product(
	product_id VARCHAR(10) PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    status VARCHAR(50) ,
    category_id VARCHAR(10),
    FOREIGN KEY (category_id) REFERENCES category(category_id)
);

CREATE TABLE orthers(
	orther_id INT PRIMARY KEY AUTO_INCREMENT,
    orther_date DATETIME NOT NULL,
    total_amount DECIMAL(15,2) NOT NULL,
    customer_name VARCHAR(100)
);

CREATE TABLE other_detail(
	detail_id INT PRIMARY KEY AUTO_INCREMENT,
    orther_id INT NOT NULL,
    product_id VARCHAR(10),
    quantity INT NOT NULL,
    subtotal DECIMAL(12,2) NOT NULL,
    FOREIGN KEY (orther_id) REFERENCES orthers(orther_id)
);

INSERT INTO category(category_id, category_name, descripiton)
VALUES  ('C01','Coffe','All types of coffee beans and brews'),
		('C02','Tea & Fruit','Fresh fruit juices and tea'),
        ('C03','Bakery','Cakes and pastries');

INSERT INTO product(product_id,product_name,price,status,category_id)
VALUES	('P001','Espresso',35000.00,'Available','C01'),
		('P002','Matcha Latte',45000.00,'Available','C02'),
        ('P003','Tiramisu',55000.00,'Available','C03'),
        ('P004','Cold Brew',50000.00,'Out of Stock','C01'),
        ('P005','Croissiant',30000.00,'Available','C03');
        
INSERT INTO orthers(orther_id, orther_date, total_amount, customer_name)
VALUES	(1,'2025-01-01 08:30:00',80000.00,'Mr_An'),
		(2,'2025-01-01 09:15:00', 45000.00,'Mrs_Hoa'),
		(3,'2025-01-02 14:00:00',140000.00,'Mr.Binh'),
        (4,'2025-01-03 10:00:00',35000.00,'Anonymous'),
        (5,'2025-01-03 11:20:00',90000.00,'Ms.Lan');
        
INSERT INTO other_detail(detail_id, orther_id,product_id, quantity, subtotal)
VALUES	(1,'1','P001',1,35000.00),
		(2,'1','P004',1,50000.00),
        (3,'1','P002',3,135000.00),
        (4,'3','P001',2,70000.00),
        (5,'5','P003',2,110000.00);

-- CHUYỂN TRẠNG THÁI STATUS COLD BREW SANG AVAILABLE
UPDATE product
SET status = 'Available'
WHERE product_id = P004;

-- TĂNG GIÁ PRICE THÊM 10%
UPDATE product
SET price = price*1.1
WHERE catogery_id = C03;

-- XOÁ CÁC ĐƠN HÀNG CÓ SỐ LƯỢNG BẰNG 0 HOẶC TỔNG ĐƠN < 50000
DELETE FROM orther_details
WHERE quantity BETWEEN 0 AND 50000;

-- LIỆT KÊ CÁC SẢN PHẨM CÓ GIÁ TRÊN 40000 VÀ CÓ TRẠNG THÁI Available
SELECT product_id, product_name, price FROM product
WHERE price >= '40000' AND status ='Available';

-- LẤY SẢN PHẨM CÓ TỪ M
SELECT orther_id, orther_date, customer_name FROM orthers
WHERE customer_name LIKE 'M%';

-- SẮP XẾP THEO GIẢM DẦN
SELECT product_name, price FROM product
ORDER BY price ASC;

-- LẤY 3 ĐƠN HÀNG MỚI NHẤT DỰA VÀO orthers_date
SELECT orther_date, total_amount, customer_name FROM orthers
WHERE orther_date > '2025-01-01 09:30:00';

-- BỎ QUA 2 SẢN PHẨM LẤY 3 SẢN PHẨM SAU
SELECT * FROM product
LIMIT 3 OFFSET 2;

-- HIỂN THỊ TÊN DANH MỤC CỦA TỪNG SẢN PHẨM
SELECT 
	product.product_name, 
	product.price, 
	category.category_name 
	FROM product 
    INNER JOIN category 
    ON product.category_id = category.category_id; 

-- LẤY SẢN PHẨM CÓ GIÁ CAO HƠN TRUNG BÌNH
SELECT * FROM product
WHERE price > (SELECT AVG(price) FROM product);


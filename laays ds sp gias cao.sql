create database LayDanhSachSanPhamGiaCao;
use LayDanhSachSanPhamGiaCao;
create table products(
product_id int primary key auto_increment,
product_name varchar (50) not null,
price decimal (10,2) not null check (price > 0),
stock int not null check (stock > 0)
);
insert into products (product_name,price,stock) values
('Chuột không dây Logitech M185', 250000, 50),
('Bàn phím cơ DareU EK87', 650000, 30),
('Tai nghe Sony WH-CH520', 1190000, 20),
('Màn hình Dell UltraSharp 24 inch', 5400000, 15),
('Cáp sạc nhanh Type-C Anker', 180000, 100),
('Ổ cứng SSD Samsung 500GB', 1450000, 25),
('Loa Bluetooth JBL Go 3', 890000, 40),
('Webcam Logitech C920 HD Pro', 1750000, 18),
('Đế tản nhiệt Laptop Cooler Master', 350000, 35),
('USB Kingston 64GB 3.2', 150000, 80),
('Ghế công thái học Sihoo M18', 3200000, 10),
('Balo Laptop chống sốc Targus', 720000, 45),
('Sạc dự phòng Xiaomi 20000mAh', 690000, 60),
('Router Wi-Fi 6 TP-Link Archer AX23', 1290000, 22),
('Micro thu âm HyperX SoloCast', 1350000, 12),
('Tấm lót chuột cỡ lớn Razer', 290000, 70),
('Hub chuyển đổi USB-C Ugreen 6-in-1', 550000, 55),
('Máy in laser Canon LBP2900', 3850000, 8),
('Đồng hồ thông minh Redmi Watch 4', 2190000, 16),
('Đèn bàn chống cận Rạng Đông', 220000, 90);

delimiter //
create procedure get_high_value_products ()
begin
     select * from products
     where price > 1000000;
end //
delimiter ;
call get_high_value_products() ;

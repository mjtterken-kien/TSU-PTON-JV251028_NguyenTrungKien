-- Tạo CSDL
CREATE DATABASE project_module2;
USE project_module2;

-- =========================================
-- Phần 1. Tạo bảng
-- =========================================

-- Tạo Bảng Customer

CREATE TABLE Customer (
    customer_id VARCHAR(5) PRIMARY KEY,
    customer_full_name VARCHAR(100) NOT NULL,
    customer_email VARCHAR(100) UNIQUE,
    customer_phone VARCHAR(15),
    customer_address VARCHAR(255)
);

-- Tạo Bảng Room

CREATE TABLE Room (
    room_id VARCHAR(5) PRIMARY KEY,
    room_type VARCHAR(50),
    room_price DECIMAL(10,2),
    room_status VARCHAR(20),
    room_area INT
);

-- Tạo Bảng Booking

CREATE TABLE Booking (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id VARCHAR(5),
    room_id VARCHAR(5),
    check_in_date DATE,
    check_out_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    FOREIGN KEY (room_id) REFERENCES Room(room_id)
);

-- Tạo Bảng Payment

CREATE TABLE Payment (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    booking_id INT,
    payment_method VARCHAR(50),
    payment_date DATE,
    payment_amount DECIMAL(10,2),
    CONSTRAINT chk_payment_method 
        CHECK (payment_method IN ('Cash', 'Credit Card', 'Bank Transfer')),
    FOREIGN KEY (booking_id) REFERENCES Booking(booking_id)
);

-- 2. Chèn dữ liệu

-- Thêm Dữ liệu Bảng Customer
INSERT INTO Customer (customer_id, customer_full_name, customer_email, customer_phone, customer_address)
VALUES
('C001', 'Nguyen Anh Tu', 'tu.nguyen@example.com', '0912345678', 'Hanoi, Vietnam'),
('C002', 'Tran Thi Mai', 'mai.tran@example.com', '0923456789', 'Ho Chi Minh, Vietnam'),
('C003', 'Le Minh Hoang', 'hoang.le@example.com', '0934567890', 'Danang, Vietnam'),
('C004', 'Pham Hoang Nam', 'nam.pham@example.com', '0945678901', 'Hue, Vietnam'),
('C005', 'Vu Minh Thu', 'thu.vu@example.com', '0956789012', 'Hai Phong, Vietnam'),
('C006', 'Nguyen Thi Lan', 'lan.nguyen@example.com', '0967890123', 'Quang Ninh, Vietnam'),
('C007', 'Bui Minh Tuan', 'tuan.bui@example.com', '0978901234', 'Bac Giang, Vietnam'),
('C008', 'Pham Quang Hieu', 'hieu.pham@example.com', '0989012345', 'Quang Nam, Vietnam'),
('C009', 'Le Thi Lan', 'lan.le@example.com', '0990123456', 'Da Lat, Vietnam'),
('C010', 'Nguyen Thi Mai', 'mai.nguyen@example.com', '0901234567', 'Can Tho, Vietnam');

-- Thêm Dữ liệu Bảng Room

INSERT INTO Room (room_id, room_type, room_price, room_status, room_area)
VALUES
('R001', 'Single', 100.0, 'Available', 25),
('R002', 'Double', 150.0, 'Booked', 40),
('R003', 'Suite', 250.0, 'Available', 60),
('R004', 'Single', 120.0, 'Booked', 30),
('R005', 'Double', 160.0, 'Available', 35);

-- Thêm Dữ liệu Bảng Booking 

INSERT INTO Booking (customer_id, room_id, check_in_date, check_out_date, total_amount)
VALUES
('C001', 'R001', '2025-03-01', '2025-03-05', 400.0),
('C002', 'R002', '2025-03-02', '2025-03-06', 600.0),
('C003', 'R003', '2025-03-03', '2025-03-07', 1000.0),
('C004', 'R004', '2025-03-04', '2025-03-08', 480.0),
('C005', 'R005', '2025-03-05', '2025-03-09', 800.0),
('C006', 'R001', '2025-03-06', '2025-03-10', 400.0),
('C007', 'R002', '2025-03-07', '2025-03-11', 600.0),
('C008', 'R003', '2025-03-08', '2025-03-12', 1000.0),
('C009', 'R004', '2025-03-09', '2025-03-13', 480.0),
('C010', 'R005', '2025-03-10', '2025-03-14', 800.0);

-- Thêm Dữ liệu Bảng Payment 

INSERT INTO Payment (booking_id, payment_method, payment_date, payment_amount)
VALUES
(1, 'Cash', '2025-03-05', 400.0),
(2, 'Credit Card', '2025-03-06', 600.0),
(3, 'Bank Transfer', '2025-03-07', 1000.0),
(4, 'Cash', '2025-03-08', 480.0),
(5, 'Credit Card', '2025-03-09', 800.0),
(6, 'Bank Transfer', '2025-03-10', 400.0),
(7, 'Cash', '2025-03-11', 600.0),
(8, 'Credit Card', '2025-03-12', 1000.0),
(9, 'Bank Transfer', '2025-03-13', 480.0),
(10, 'Cash', '2025-03-14', 800.0);
-- ---------------------------------
-- 3 Cập nhật dữ liệu
-- ---------------------------------
UPDATE Booking b
JOIN Room r ON b.room_id = r.room_id
SET b.total_amount = r.room_price * DATEDIFF(b.check_out_date, b.check_in_date)
WHERE r.room_status = 'Booked'
  AND b.check_in_date < CURDATE()
  AND b.check_out_date > b.check_in_date;
  -- ------------------------------
  -- 4 Xóa dữ liệu 
  -- ------------------------------
DELETE FROM Payment
  WHERE payment_method = 'Cash'
  AND payment_amount < 500
  AND payment_id IS NOT NULL;
  -- ===========================================
  -- PHẦN 2: Truy vấn dữ liệu
  -- ===========================================
  -- 5 Lấy thông tin khách hàng gồm mã khách hàng, họ tên, email, số điện thoại và địa chỉ được sắp xếp theo họ tên khách hàng tăng dần
SELECT customer_id,
       customer_full_name,
       customer_email,
       customer_phone,
       customer_address
FROM Customer
ORDER BY customer_full_name ASC;
-- 6  Lấy thông tin các phòng khách sạn gồm mã phòng, loại phòng, giá phòng và diện tích phòng, sắp xếp theo giá phòng giảm dần
SELECT room_id,
       room_type,
       room_price,
       room_area
FROM Room
ORDER BY room_price DESC;
-- 7 Lấy thông tin khách hàng và phòng khách sạn đã đặt, gồm mã khách hàng, họ tên khách hàng, mã phòng, ngày nhận phòng và ngày trả phòng
SELECT c.customer_id,
       c.customer_full_name,
       b.room_id,
       b.check_in_date,
       b.check_out_date
FROM Booking b
JOIN Customer c ON b.customer_id = c.customer_id;
-- 8  Lấy danh sách khách hàng và tổng tiền đã thanh toán khi đặt phòng, gồm mã khách hàng, họ tên khách hàng, phương thức thanh toán và số tiền thanh toán, sắp xếp theo số tiền thanh toán giảm dần
SELECT c.customer_id,
       c.customer_full_name,
       p.payment_method,
       p.payment_amount
FROM Payment p
JOIN Booking b ON p.booking_id = b.booking_id
JOIN Customer c ON b.customer_id = c.customer_id
ORDER BY p.payment_amount DESC;

-- 9 Lấy thông tin khách hàng từ vị trí thứ 2 đến thứ 4 trong bảng Customer được sắp xếp theo tên khách hàng

SELECT *
FROM Customer
ORDER BY customer_full_name ASC
LIMIT 1, 3;

-- 10 Lấy danh sách khách hàng đã đặt ít nhất 2 phòng và có tổng số tiền thanh toán trên 1000, gồm mã khách hàng, họ tên khách hàng và số lượng phòng đã đặt

SELECT c.customer_id, c.customer_full_name, COUNT(b.booking_id) AS total_rooms_booked
FROM Customer c
JOIN Booking b ON c.customer_id = b.customer_id
JOIN Payment p ON b.booking_id = p.booking_id
GROUP BY c.customer_id, c.customer_full_name
HAVING COUNT(b.booking_id) >= 2 AND SUM(p.payment_amount) > 1000;
   
-- 11 Lấy danh sách các phòng có tổng số tiền thanh toán dưới 1000 và có ít nhất 3 khách hàng đặt, gồm mã phòng, loại phòng, giá phòng và tổng số tiền thanh toán

SELECT r.room_id,
       r.room_type,
       r.room_price, SUM(p.payment_amount) AS total_payment
FROM Room r
JOIN Booking b ON r.room_id = b.room_id
JOIN Payment p ON b.booking_id = p.booking_id
GROUP BY r.room_id, r.room_type, r.room_price
HAVING SUM(p.payment_amount) < 1000 AND COUNT(DISTINCT b.customer_id) >= 3;
   
-- 12 Lấy danh sách các khách hàng có tổng số tiền thanh toán lớn hơn 1000, gồm mã khách hàng, họ tên khách hàng, mã phòng, tổng số tiền thanh toán

SELECT c.customer_id,
       c.customer_full_name,
       b.room_id, SUM(p.payment_amount) AS total_payment
FROM Customer c
JOIN Booking b ON c.customer_id = b.customer_id
JOIN Payment p ON b.booking_id = p.booking_id
GROUP BY c.customer_id, c.customer_full_name, b.room_id
HAVING SUM(p.payment_amount) > 1000;

-- 13 Lấy danh sách các khách hàng Mã KH, Họ tên, Email, SĐT) có họ tên chứa chữ "Minh" hoặc địa chỉ (address) ở "Hanoi". Sắp xếp kết quả theo họ tên tăng dần

SELECT customer_id,
       customer_full_name,
       customer_email,
       customer_phone
FROM Customer
WHERE customer_full_name LIKE '%Minh%' OR customer_address LIKE '%Hanoi%'
ORDER BY customer_full_name ASC;

-- 14 Lấy danh sách tất cả các phòng (Mã phòng, Loại phòng, Giá), sắp xếp theo giá phòng giảm dần.
-- Hiển thị 5 phòng tiếp theo sau 5 phòng đầu tiên (tức là lấy kết quả của trang thứ 2, biết mỗi trang có 5 phòng)

SELECT room_id,
       room_type,
       room_price
FROM Room
ORDER BY room_price DESC
LIMIT 5 OFFSET 5;

-- =============================================
-- Tạo VIEW
-- =============================================

-- 15 View Phòng và khách hàng đã đặt (trước ngày 2025-03-10)

CREATE VIEW view_room_customer_before_20250310 AS
SELECT r.room_id,
       r.room_type,
       c.customer_id,
       c.customer_full_name
FROM Booking b
JOIN Room r ON b.room_id = r.room_id
JOIN Customer c ON b.customer_id = c.customer_id
WHERE b.check_in_date < '2025-03-10';

-- 16 View Khách hàng và phòng đã đặt (S phòng lớn hơn 30 mét vuông)

CREATE VIEW view_customer_room_area_gt_30 AS
SELECT c.customer_id,
       c.customer_full_name,
       r.room_id,
       r.room_area
FROM Booking b
JOIN Customer c ON b.customer_id = c.customer_id
JOIN Room r ON b.room_id = r.room_id
WHERE r.room_area > 30;

-- ===========================================================
-- Tạo Trigger
-- ==============================================================

-- 17 Tạo Trigger: check_insert_booking

DELIMITER $$
CREATE TRIGGER check_insert_booking
BEFORE INSERT ON Booking
FOR EACH ROW
BEGIN
    IF NEW.check_in_date > NEW.check_out_date THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Ngày đặt phòng không thể sau ngày trả phòng được !';
    END IF;
END$$
DELIMITER ;

-- 18 Tạo Trigger: update_room_status_on_booking

DELIMITER $$
CREATE TRIGGER update_room_status_on_booking
AFTER INSERT ON Booking
FOR EACH ROW
BEGIN
    UPDATE Room
    SET room_status = 'Booked'
    WHERE room_id = NEW.room_id;
END$$

DELIMITER ;

-- ========================================================
-- Tạo Store Procedure
-- ========================================================

-- 19 Tạo Stored Procedure add_customer

DELIMITER $$
CREATE PROCEDURE add_customer(
    IN p_customer_id VARCHAR(5),
    IN p_full_name VARCHAR(100),
    IN p_email VARCHAR(100),
    IN p_phone VARCHAR(15),
    IN p_address VARCHAR(255)
)
BEGIN
    INSERT INTO Customer(
        customer_id,
        customer_full_name,
        customer_email,
        customer_phone,
        customer_address
    )
    VALUES(
        p_customer_id,
        p_full_name,
        p_email,
        p_phone,
        p_address
    );
END$$
DELIMITER ;

-- 20 Tạo Store Procedure add_payment

DELIMITER $$
CREATE PROCEDURE add_payment(
    IN p_booking_id INT,
    IN p_payment_method VARCHAR(50),
    IN p_payment_amount DECIMAL(10,2),
    IN p_payment_date DATE
)
BEGIN
    INSERT INTO Payment(
        booking_id,
        payment_method,
        payment_date,
        payment_amount
    )
    VALUES(
        p_booking_id,
        p_payment_method,
        p_payment_date,
        p_payment_amount
    );
END$$
DELIMITER ;
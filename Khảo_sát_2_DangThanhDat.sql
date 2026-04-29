DROP DATABASE IF EXISTS LibraryManagement;
CREATE DATABASE LibraryManagement;
USE LibraryManagement;

-- Bảng sách
CREATE TABLE BOOKS(
book_id VARCHAR(10) PRIMARY KEY,
book_name VARCHAR(100) NOT NULL,
author VARCHAR(100),
publish_year INT,
quantity INT DEFAULT 0
);

-- Bảng độc giả
CREATE TABLE READERS(
reader_id VARCHAR(10) PRIMARY KEY,
full_name VARCHAR(100) NOT NULL,
email VARCHAR(100) UNIQUE,
phone VARCHAR(20),
birth_date DATE
);

-- Bảng phiếu mượn
CREATE TABLE BORROW_CARDS(
borrow_id VARCHAR(10) PRIMARY KEY,
borrow_date DATE NOT NULL,
due_date DATE,
reader_id VARCHAR(10),
FOREIGN KEY(reader_id) REFERENCES READERS(reader_id)
);

-- Bảng chi tiết mượn
CREATE TABLE BORROW_DETAILS(
borrow_id VARCHAR(10),
book_id VARCHAR(10),
book_condition VARCHAR(10),
borrow_fee DECIMAL(10,2) DEFAULT 0,

PRIMARY KEY(borrow_id,book_id),

FOREIGN KEY(borrow_id)
REFERENCES BORROW_CARDS(borrow_id),

FOREIGN KEY(book_id)
REFERENCES BOOKS(book_id)
);

-- Thêm địa chỉ
ALTER TABLE READERS
ADD address TEXT;

-- Đổi tên cột publish_year thành Nam Phat Hanh
ALTER TABLE BOOKS
RENAME COLUMN publish_year TO Nam_Phat_Hanh;

-- Xóa bảng
-- DROP TABLE BORROW_DETAILS;
-- DROP TABLE BORROW_CARDS;

-- Thêm dữ liệu
-- Book
INSERT INTO BOOKS 
VALUES
('B001', 'The Adventures of Sherlock Holmes', 'Arthur Conan Doyle', 1892, 10),
('B002', 'Cho tôi xin một vé đi tuổi thơ', 'Nguyễn Nhật Ánh', 2008, 15),
('B003', 'Mắt biếc', 'Nguyễn Nhật Ánh', 1990, 8),
('B004', 'Làm bạn với bầu trời', 'Nguyễn Nhật Ánh', 2019, 13),
('B005', 'Tiếng gọi nơi hoang dã', 'Jack London', 1903, 7),
('B006', 'Nanh trắng', 'Jack London', 1906, 9),
('B007', 'Kokuhaku', 'Minato Kanae', 2008, 6),
('B008', 'Sĩ số lớp vắng 0', 'Emma Hạ My', 2023, 12),
('B009', 'The Silent Patient', 'Alex Michaelides', 2019, 5),
('B010', 'Lập trình SQL căn bản', 'Đoàn Thiện Ngân', 2020, 12);

-- Reader
INSERT INTO READERS 
VALUES
('R001', 'Nguyen Van A', 'nguyenvana@gmail.com', '0912635267', '2005-07-12', 'Hồ Chí Minh'),
('R002', 'Tran Thi B', 'tranthib@gmail.com', '0841993728', '2006-12-03', 'Đồng Nai'),
('R003', 'Le Van C', 'levanc@gmail.com', NULL, '2003-01-20', 'Cần Thơ'),
('R004', 'Pham Thi D', 'phamthid@gmail.com', '0955137745', '2008-08-11', 'Bình Dương'),
('R005', 'Hoang Van E', 'hoangvane@gmail.com', '0919924366', '2007-08-15', 'Hà Nội');

-- Borrow card
INSERT INTO BORROW_CARDS 
VALUES
('PM001', '2026-04-02', '2026-04-12', 'R001'),
('PM002', '2026-04-05', '2026-04-15', 'R002'),
('PM003', '2026-03-20', '2026-03-30', 'R004'),
('PM004', '2026-04-18', '2026-04-28', 'R005'),
('PM005', '2026-05-01', '2026-05-11', 'R001');

-- Borrow detail
INSERT INTO BORROW_DETAILS 
VALUES
('PM001', 'B010', 'Mới', 10000),
('PM001', 'B004', 'Cũ', 12000),
('PM002', 'B002', 'Cũ', 8000),
('PM002', 'B003', 'Mới', 9000),
('PM003', 'B005', 'Cũ', 15000),
('PM003', 'B009', 'Mới', 11000),
('PM004', 'B006', 'Mới', 10000),
('PM004', 'B007', 'Cũ', 12000),
('PM004', 'B010', 'Cũ', 13000),
('PM005', 'B001', 'Cũ', 11000);

-- Tăng 5 quyển sách của Nguyễn Nhật Ánh
SET SQL_SAFE_UPDATES = 0;
UPDATE BOOKS
SET quantity = quantity + 5
WHERE author = 'Nguyễn Nhật Ánh';

SET SQL_SAFE_UPDATES = 1;

-- Xóa độc giả ko có email
DELETE FROM READERS
WHERE email IS NULL;

-- Sách xuất bản từ 2015 - 2023
SELECT *
FROM BOOKS
WHERE Nam_Phat_Hanh BETWEEN 2015 AND 2023;

-- Độc giả mượn sách trong tháng 4/2026
SELECT r.full_name,
       b.borrow_id
FROM READERS r
JOIN BORROW_CARDS b
ON r.reader_id = b.reader_id
WHERE MONTH(b.borrow_date) = 4
AND YEAR(b.borrow_date) = 2026;

-- Tên sách đã được mượn trong phiếu mượn có mã là 'PM001'
SELECT b.book_name
FROM BOOKS b
JOIN BORROW_DETAILS bd
ON b.book_id=bd.book_id
WHERE bd.borrow_id = 'PM001';

-- Độc giả đã mượn quyển sách có tên là 'Lập trình SQL căn bản'
SELECT DISTINCT
r.full_name,
r.phone
FROM READERS r
JOIN BORROW_CARDS bc
ON r.reader_id=bc.reader_id
JOIN BORROW_DETAILS bd
ON bc.borrow_id=bd.borrow_id
JOIN BOOKS b
ON bd.book_id=b.book_id
WHERE b.book_name = 'Lập trình SQL căn bản';

-- Các phiếu mượn của những quyển sách do tác giả 'Jack London' viết
SELECT
bd.borrow_id,
b.book_name,
bd.book_condition
FROM BORROW_DETAILS bd
JOIN BOOKS b
ON bd.book_id = b.book_id
WHERE b.author = 'Jack London';
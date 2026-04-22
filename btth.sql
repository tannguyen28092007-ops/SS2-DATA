CREATE DATABASE dtb_ss02;
USE dtb_ss02;

CREATE TABLE books(
	book_id CHAR(5) PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    quantity INT CHECK(quantity >= 0),
    rental_price DECIMAL(10,2) DEFAULT 5000
);

ALTER TABLE books
ADD COLUMN date_time DATE;

CREATE TABLE borrow_books (
	borrow_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id CHAR(5),
    borrow_date DATE DEFAULT (CURRENT_DATE),
    CONSTRAINT FOREIGN KEY (book_id) REFERENCES books(book_id)
);

-- XÓA CỘT DATE-INPUT CỦA BẢNG BOOKS
-- CẬP NHẬT LẠI KIỂU DỮ LIỆU CỦA CỘT BORROW_DATE
-- (NGÀY THÁNG GIỜ PHÚT GIÂY)
ALTER TABLE books
DROP COLUMN date_time;

ALTER TABLE borrow_books
MODIFY COLUMN borrow_date DATETIME;


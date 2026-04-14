-- 1. Thiếu ràng buộc NOT NULL cho Email
-- Hiện tại: Email cho phép NULL
-- Vấn đề: Có khách hàng không có email : hệ thống gửi email bị lỗi (crash)
-- 2. Thiếu ràng buộc kiểm tra định dạng Email
-- Hiện tại: Email là VARCHAR nhưng không kiểm tra nội dung
-- Vấn đề: Người dùng có thể nhập sai (ví dụ: abc, 123) : dữ liệu không hợp lệ
-- 3. Thiếu ràng buộc cho Age
-- Hiện tại: Age là số nguyên nhưng không có giới hạn
-- Vấn đề: Có thể nhập tuổi âm (ví dụ: -5) : sai thực tế
-- 4. Thiếu ràng buộc NOT NULL cho FullName
-- Hiện tại: FullName có thể NULL
-- Vấn đề: Không biết khách hàng là ai : khó quản lý


CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY,
    FullName VARCHAR(100),
    Email VARCHAR(100),
    Age INT 
);

ALTER TABLE CUSTOMERS
MODIFY FullName VARCHAR(100) NOT NULL;

ALTER TABLE CUSTOMERS
MODIFY Email VARCHAR(100) NOT NULL;

ALTER TABLE CUSTOMERS
ADD CONSTRAINT chk_age CHECK (Age >= 0);

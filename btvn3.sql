create database shop_management_db;
use shop_management_db;
drop table customers;
-- 1. Tạo bảng khách hàng với hàng chục cột (mô phỏng bảng lớn)
CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100) not null,
    Email VARCHAR(100) unique,
    City VARCHAR(50) not null,
    LastPurchaseDate date not null , -- Ngày mua hàng cuối cùng
    Status VARCHAR(20) default 'active', -- Trạng thái tài khoản (Active, Locked...)
    Gender VARCHAR(10),
    DateOfBirth DATE ,
    Points INT not null default 0,
    Address VARCHAR(255) 
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 2. Dữ liệu mẫu với các "Bẫy dữ liệu"
-- Lưu ý: Trong MySQL không cần tiền tố N'' trước các chuỗi tiếng Việt
INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status) VALUES
('Nguyễn Văn A', 'a@gmail.com', 'Hà Nội', '2025-05-20', 'Active'), -- Khách tiềm năng (hơn 6 tháng)
('Trần Thị B', 'bt@gmail.com', 'Hà Nội', '2026-02-10', 'Active'), -- Mới mua (loại)
('Lê Văn C', NULL, 'Hà Nội', '2025-01-15', 'Active'), -- Lỗi: Không có Email
('Phạm Minh D', 'd@gmail.com', 'Hà Nội', '2024-12-01', 'Locked'), -- Lỗi: Tài khoản bị khóa
('Hoàng Anh E', 'eha@gmail.com', 'TP HCM', '2025-03-01', 'Active'); -- Lỗi: Sai thành phố

select Fullname, Email from CUSTOMERS
where LastPurchaseDate < '2025-10-1' 
and not email = 'null'
and not status = 'locked'
and city = 'Hà Nội'

-- Input sẽ quét ở bảng customers cần trả ra 2 cột là Fullname, Email. Việc dùng select all trong trường hợp này là không cần thiết vì sếp chỉ cần lấy ra email và tên để kích cầu thôi làm dư thừa dữ liệu không cần thiết
-- các LOGIC là nếu LastPurchaseDate có ngày bé hơn '2025-10-1' (6 tháng trước) nghĩa là trong 6 tháng gần đây người tiêu dùng không mua gì cả lên sẽ lấy ra dữ liệu của người đó và là true còn nếu số ngày tháng năm lớn hơn thì là false
-- not email = 'null' có nghĩa là sẽ không lấy ra các cọt có email là null
-- not status = 'locked' sẽ khôg lấy ra các cột có status là locked
-- city = 'Hà Nội' lấy ra các cột có city là hà nội



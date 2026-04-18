create database oderlist;
use oderlist;

-- 1. Cầu trúc bằng đơn hàng hiện tại
CREATE TABLE ORDERS (
OrderID INT PRIMARY KEY AUTO_INCREMENT,
CustomerName VARCHAR( 100),
OrderDate DATETIME,
TotalAmount DECIMAL(18, 2),
Status VARCHAR(20), -- 'Completed', 'Canceled', 'Pending'
-- Giải pháp Soft Delete thường yêu câu thêm cột này:
-- Trong MySQL, TINYINT(1) thường được dùng thay cho BIT
IsDeleted TINYINT(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 2. Dữ liệu thực tế: Hỗn hợp đơn hang thanh công và đơn hang bị hủy
INSERT INTO ORDERS (CustomerName, OrderDate, TotalAmount, Status) VALUES
('Nguyen Van A', '2023-01-10', 500000, 'Completed' ),
('Khach hang vang lai', '2023-02-15', 1200000, 'Canceled' ), -- "Rac" can xu lý
('Trần Thị B', '2023-05-20', 300000, 'Canceled' ),
('Lê Văn C', '2024-01-05', 850000, 'Completed' );

-- 3. Vần đề truy vấn chậm:
-- Môi khí tìm đơn hằng "Sống", hệ thông vẫn phải quét qua đồng đơn "Huy"
SELECT * FROM ORDERS WHERE Status = 'Completed';
SELECT OrderID, CustomerName, OrderDate, TotalAmount
FROM ORDERS
WHERE Status = 'Completed'
  AND IsDeleted = 0;

-- "Rac" can xu lý
UPDATE ORDERS
SET IsDeleted = 1
WHERE Status = 'Canceled';
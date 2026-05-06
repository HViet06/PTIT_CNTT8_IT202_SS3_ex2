-- 1. Cấu trúc bảng ban đầu
CREATE TABLE SHIPPERS (
    ShipperID INT PRIMARY KEY AUTO_INCREMENT,
    ShipperName VARCHAR(255),
    Phone VARCHAR(20)
);

-- 2. DÒNG LỆNH LỖI 1: Hệ thống báo "Syntax Error"
-- Hãy tìm xem dấu nháy đơn đang bị thiếu ở đâu?
INSERT INTO SHIPPERS (ShipperName, Phone)
VALUES ('Giao Hàng Nhanh, '0901234567');
-- 3. DÒNG LỆNH LỖI 2: Hệ thống chạy được nhưng dữ liệu bị
-- "Kẹt" (Thiếu thông tin)
-- Tại sao cột Phone lại bị NULL trong trường hợp này?
INSERT INTO SHIPPERS
VALUES ('Viettel Post');


/*
	Phân tích:
		nên thêm not null vào phone
        chỗ values giao hàng nhanh thiếu mất 1 dấu nháy đơn
        bảng có 3 cột là id, name và phone nhưng chỉ truyền 1 gia trị 
        giá trị viettel post đó sẽ nhận vào ID từ đó gây ra lỗi
*/

-- Viết lại lệnh insert
INSERT INTO SHIPPERS (ShipperName, Phone)
VALUES ('Giao Hàng Nhanh', '0901234567');

INSERT INTO SHIPPERS (ShipperName, Phone)
VALUES ('Viettel Post', '0987654321');
-- BƯỚC 1: Tạo cột mới với kiểu dữ liệu mong muốn
ALTER TABLE USERS ADD COLUMN Phone_new VARCHAR(15);

-- BƯỚC 2: Cập nhật dữ liệu từ cột cũ sang cột mới 
-- Sử dụng LPAD để bù số 0 vào bên trái cho đủ 10 ký tự
UPDATE USERS 
SET Phone_new = LPAD(CAST(Phone AS CHAR), 10, '0')
WHERE Phone IS NOT NULL;

-- BƯỚC 3: Kiểm tra dữ liệu ở cột Phone_new, nếu ổn thì tiến hành tráo đổi
-- Xóa cột cũ
ALTER TABLE USERS DROP COLUMN Phone;

-- Đổi tên cột mới thành tên cột chính thức
ALTER TABLE USERS RENAME COLUMN Phone_new TO Phone;
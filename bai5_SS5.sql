DROP DATABASE IF EXISTS TestUsers;
CREATE DATABASE TestUsers;
USE TestUsers;

-- TẠO BẢNG
CREATE TABLE Users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    user_name VARCHAR(100),
    total_orders INT
);

-- THÊM DỮ LIỆU MẪU

INSERT INTO Users (user_name, total_orders) 
VALUES
	('Anh A', 600),
	('Anh B', 250),
	('Anh C', 50),
	('Anh D', NULL),
	('Anh E', 100),
	('Anh F', 500);


-- PHÂN LOẠI
SELECT 
    user_name,
    CASE 
        WHEN total_orders > 500 THEN 'Kim Cương'
        WHEN total_orders >= 100 THEN 'Vàng'
        ELSE 'Bạc'
    END AS Xep_Hang
FROM Users;

-- CASE WHEN điều_kiện THEN kết_quả
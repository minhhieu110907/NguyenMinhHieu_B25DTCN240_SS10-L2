CREATE DATABASE ClinicDB;
USE ClinicDB;

CREATE TABLE Inventory (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(100),
    stock_quantity INT
);


INSERT INTO Inventory (item_id, item_name, stock_quantity) VALUES
(1, 'Găng tay y tế', 100),
(2, 'Khẩu trang', 200),
(3, 'Ống tiêm', 150),
(4, 'Bông băng', 300),
(5, 'Nước sát khuẩn', 80);


DELIMITER //

CREATE PROCEDURE AddInventory(
    IN p_item_id INT,
    IN p_quantity INT
)
BEGIN
    IF p_quantity < 0 THEN
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Quantity must be greater than 0';
	END IF;
        
	UPDATE Inventory
	SET stock_quantity = stock_quantity + p_quantity
	WHERE item_id = p_item_id;
    
    IF ROW_COUNT() = 0 THEN 
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Item not found';
    END IF;
END //

DELIMITER ;

CALL AddInventory(10, 500);
SELECT * FROM Inventory;

-- LỖI LOGIC TRONG THỦ TỤC : CHƯA KIỂM TRA SỐ LƯỢNG UPDATE VÀO ( BÁO LỖI NẾU < 0 ) VÀ BÁO LỖI KHI KHÔNG CÓ DÒNG NÀO ĐƯỢC UPDATE ( KHÔNG UPDATE VÀO ID TỒN TẠI TRONG BẢNG ).
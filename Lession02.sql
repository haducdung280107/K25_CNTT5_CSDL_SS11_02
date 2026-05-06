DELIMITER / /
CREATE PROCEDURE AddInventory (IN p_item_id INT, IN p_quantity INT) 
BEGIN
UPDATE Inventory 
SET stock_quantity = stock_quantity + p_quantity 
WHERE item_id = p_item_id; 
END / /
DELIMITER ;

CALL AddInventory(10, -50);
/*
Giải thích lý do gây mất hàng: Lệnh UPDATE hiện tại thực hiện phép tính stock_quantity + p_quantity.
Khi truyền vào số âm, phép cộng biến thành phép trừ
*/


drop PROCEDURE AddInventory;

DELIMITER //

CREATE PROCEDURE AddInventory (IN p_item_id INT, IN p_quantity INT)
BEGIN
    -- Kiểm tra quy tắc hệ thống: Số lượng nhập vào phải lớn hơn 0
    IF p_quantity > 0 THEN
        UPDATE Inventory 
        SET stock_quantity = stock_quantity + p_quantity 
        WHERE item_id = p_item_id;
    ELSE
        -- Bạn có thể thêm thông báo lỗi ở đây nếu cần
        SELECT 'Lỗi: Số lượng nhập kho phải lớn hơn 0' AS ErrorMessage;
    END IF;
END //

DELIMITER ;



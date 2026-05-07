DELIMITER //

CREATE PROCEDURE AddInventory(IN p_item_id INT, IN p_quantity INT)
BEGIN
    UPDATE Inventory
    SET stock_quantity = stock_quantity + p_quantity
    WHERE item_id = p_item_id;
END //

DELIMITER ;

CALL AddInventory(10, -9999);
-- Lệnh UPDATE hiện tại lại gây mất hàng trong kho do chưa ktra đối số khi truyền vào, nếu nhập gtri âm thì sẽ trừ trực tiếp trong kho đi

	-- Phần B: Sửa chữa mã nguồn
DROP PROCEDURE AddInventory;

DELIMITER //

CREATE PROCEDURE AddInventory(IN p_item_id INT, IN p_quantity INT)

BEGIN
	IF(p_quantity > 0) THEN
		UPDATE Inventory
		SET stock_quantity = stock_quantity + p_quantity
		WHERE item_id = p_item_id;
	END IF;    
END //

DELIMITER ;

CALL AddInventory(10, -9999);
CREATE DATABASE IF NOT EXISTS tienda;
USE tienda;


CREATE TABLE IF NOT EXISTS productos (
    id     INT AUTO_INCREMENT PRIMARY KEY, 
    nombre VARCHAR(100)   NOT NULL,        
    precio DECIMAL(10,2)  NOT NULL,         
    stock  INT            NOT NULL          
);


DROP PROCEDURE IF EXISTS sp_insertar_producto;
DROP PROCEDURE IF EXISTS sp_actualizar_precio;
DROP PROCEDURE IF EXISTS sp_productos_bajo_stock;



DELIMITER $$



CREATE PROCEDURE sp_insertar_producto(
    IN p_nombre VARCHAR(100),
    IN p_precio DECIMAL(10,2),
    IN p_stock  INT
)
BEGIN
    
    INSERT INTO productos (nombre, precio, stock)
    VALUES (p_nombre, p_precio, p_stock);
END$$


CREATE PROCEDURE sp_actualizar_precio(
    IN p_id           INT,
    IN p_nuevo_precio DECIMAL(10,2)
)
BEGIN
    
    UPDATE productos
    SET precio = p_nuevo_precio
    WHERE id = p_id;
END$$



CREATE PROCEDURE sp_productos_bajo_stock(
    IN p_stock_minimo INT
)
BEGIN
    
    SELECT id, nombre, precio, stock
    FROM productos
    WHERE stock < p_stock_minimo;
END$$



DELIMITER ;

CALL sp_insertar_producto('Arroz 1kg', 4500.00, 50);
CALL sp_insertar_producto('Aceite 1L', 12000.00, 8);
CALL sp_insertar_producto('Azúcar 1kg', 3800.00, 5);


SELECT * FROM productos;


CALL sp_actualizar_precio(1, 4800.00);


SELECT * FROM productos WHERE id = 1;


CALL sp_productos_bajo_stock(10);
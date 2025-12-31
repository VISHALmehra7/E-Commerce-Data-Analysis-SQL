-- 1. Build a procedure that returns sales statistics for a given month.

DELIMITER $$
CREATE PROCEDURE monthly_data(IN u_month INT,IN u_year INT)
BEGIN

SELECT month,revenue FROM monthly_sales WHERE month=u_month and year=u_year;

END$$ 
DELIMITER ;
DROP PROCEDURE IF EXISTS monthly_data;
CALL monthly_data(12,2024);


-- 2.Create a procedure to check whether a product can be ordered based on stock. 

DROP PROCEDURE IF EXISTS check_product_availability;

DELIMITER $$

CREATE PROCEDURE check_product_availability(
    IN u_product_name VARCHAR(50),
    OUT availability VARCHAR(50)
)
BEGIN
    DECLARE v_stock INT;

  
    SELECT stock_level INTO v_stock 
    FROM product_stock_status 
    WHERE productname = u_product_name;


    IF v_stock = 0 THEN
        SET availability = "CANNOT BE ORDERED";
    ELSE
        SET availability = "CAN BE ORDERED";
    END IF;
END $$

DELIMITER ;

CALL check_product_availability("Striped Long Sleeve Shirt", @result);
SELECT @result;


















CREATE DATABASE session11_bai3;
USE session11_bai3;

CREATE TABLE Patients (
	patient_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_name VARCHAR(100) NOT NULL,
    patient_type VARCHAR(20) CHECK (patient_type IN ('BHYT', 'THUONG', 'VIP')),
    total_amount DECIMAL(15, 2) 
);

INSERT INTO Patients(patient_name, patient_type, total_amount)
VALUES
('Nguyen Van A', 'BHYT', 1000000),
('Tran Thi B', 'VIP', 2000000),
('Le Van C', 'THUONG', 1500000),
('Pham Thi D', 'VIP', -500000);

DELIMITER // 
CREATE PROCEDURE CalculateInvoice (
	IN p_patient_id INT,
    IN p_patient_type VARCHAR(20),
    IN p_total_amount DECIMAL(15, 2),
    OUT p_final_amount DECIMAL (15, 2),
    OUT p_message VARCHAR(255)
)
BEGIN 
	IF p_total_amount < 0 THEN 
		SET p_final_amount = 0;
		SET p_message = 'Lỗi: chi phí không hợp lệ';
	ELSE
		IF p_patient_type = 'BHYT' THEN 
			SET p_final_amount = p_total_amount * 0.2;
		ELSEIF p_patient_type = 'VIP' THEN 
			SET p_final_amount = p_total_amount * 0.9;
        ELSE 
			SET p_final_amount = p_total_amount;
		END IF; 
	SET p_message = 'Đã tính toán xong';
    END IF;
END //
DELIMITER ;

SELECT * FROM Patients;

CALL CalculateInvoice(3, 'THUONG', 1500000, @ftotal, @msg);
SELECT @ftotal, @msg;

CALL CalculateInvoice(1, 'BHYT', 1000000, @ftotal, @msg);
SELECT @ftotal, @msg; 

CALL CalculateInvoice(2, 'VIP', 2000000, @ftotal, @msg);
SELECT @ftotal, @msg 

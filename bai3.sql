USE RikkeiClinicDB;

DROP PROCEDURE IF EXISTS CalculateDischargeCost;

DELIMITER //
CREATE PROCEDURE CalculateDischargeCost(
    IN p_total_cost DECIMAL(18,2),
    IN p_patient_type VARCHAR(20)
)
BEGIN
    DECLARE v_amount DECIMAL(18,2);
    DECLARE v_msg VARCHAR(255);

    IF p_total_cost < 0 THEN
        SET v_amount = 0;
        SET v_msg = 'Lỗi chi phí k hợp lệ';
    ELSE
        IF p_patient_type = 'BHYT' THEN
            SET v_amount = p_total_cost * 0.2;
        ELSEIF p_patient_type = 'VIP' THEN
            SET v_amount = p_total_cost * 0.9;
        ELSE
            SET v_amount = p_total_cost;
        END IF;
        SET v_msg = 'đã tính xong';
    END IF;
    SELECT v_amount AS final_amount, v_msg AS message;
END //

DELIMITER ;

CALL CalculateDischargeCost(1000000, 'BHYT');

/*
1. Xác định Input / Output
Input:
	p_total_cost: Tổng chi phí bệnh nhân phải trả
	p_patient_type: Loại bệnh nhân (BHYT, VIP, THUONG)
Output:
	p_final_amount: Số tiền thực tế phải thu sau khi tính
	p_message: Thông báo kết quả (thành công hoặc lỗi)

 Vì procedure cần trả kết quả ra ngoài, nên dùng:
	IN cho dữ liệu đầu vào
	OUT cho dữ liệu trả về
2. Giải pháp & các bước (viết kiểu dễ hiểu)
	Bước 1: Kiểm tra nếu tổng chi phí < 0
	=> trả về 0 và thông báo lỗi
	Bước 2: Nếu hợp lệ thì xét loại bệnh nhân
	BHYT => tính 20%
	VIP => giảm 10%
	THUONG → giữ nguyên
	3: Sau khi tính xong
	=> trả kết quả + thông báo "Đã tính toán xong"

*/


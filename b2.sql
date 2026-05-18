-- Giải thích
-- Tính Atomicity (Nguyên tử) bắt buộc mọi giao dịch phải "thành công toàn bộ, hoặc hủy bỏ toàn bộ". 
-- Việc bệnh nhân bị "mất tích" là do hệ thống thực hiện thao tác được một nửa rồi dừng lại, vi phạm nguyên tắc cấm làm việc nửa vời này.

DELIMITER //

DROP PROCEDURE IF EXISTS TransferBed //
CREATE PROCEDURE TransferBed(IN p_patient_id INT, IN p_new_bed_id INT)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION 
    BEGIN
        ROLLBACK;
        SELECT 'Lỗi hệ thống: Quá trình chuyển giường bị gián đoạn. Dữ liệu đã được hoàn nguyên!' AS Transaction_Status;
    END;

    START TRANSACTION;
        UPDATE Beds 
        SET patient_id = NULL 
        WHERE patient_id = p_patient_id;

        UPDATE Beds 
        SET patient_id = p_patient_id 
        WHERE bed_id = p_new_bed_id;
    COMMIT;

END //

DELIMITER ;
/* =========================================================
   [BÀI TẬP] SỰ CỐ HỦY LỊCH KHÁM
   ========================================================= */

/* =========================
   PHẦN A: PHÂN TÍCH
   ========================= */

-- 1. Tái hiện lỗi hệ thống
CALL CancelAppointment(105);

-- 2. Giải thích:
-- Procedure không kiểm tra trạng thái trước khi UPDATE
-- nên lịch 'Completed' vẫn bị cập nhật thành 'Cancelled'


/* =========================
   PHẦN B: SỬA CHỮA
   ========================= */

-- 1. Xóa thủ tục cũ
DROP PROCEDURE IF EXISTS CancelAppointment;

-- 2. Tạo lại thủ tục đúng logic
DELIMITER //

CREATE PROCEDURE CancelAppointment(IN p_appointment_id INT)
BEGIN
    -- Chỉ cho phép hủy lịch đang Pending
    UPDATE Appointments
    SET status = 'Cancelled'
    WHERE appointment_id = p_appointment_id
      AND status = 'Pending';
END //

DELIMITER ;
-- MỤC TIÊU:
-- - Trả về 2 cột:
--   + Ten_Khach_Hang
--   + Xep_Hang (Kim Cương / Vàng / Bạc)

-- NGHIỆP VỤ:
-- - > 500 đơn       => Kim Cương
-- - 100 - 500 đơn   => Vàng
-- - < 100 đơn       => Bạc

-- VẤN ĐỀ DỮ LIỆU:
-- - total_orders có thể NULL (khách mới)
-- - NULL phải được xử lý thành 0 để tránh sai logic

-- CÔNG CỤ SQL SỬ DỤNG:
-- - CASE WHEN  : rẽ nhánh logic (if-else trong SQL)
-- - COALESCE   : thay thế NULL bằng giá trị mặc định

SELECT 
    name AS Ten_Khach_Hang,

    CASE 
        -- Xử lý NULL trước bằng COALESCE để tránh sai logic so sánh
        WHEN COALESCE(total_orders, 0) > 500 THEN 'Kim Cương'
        WHEN COALESCE(total_orders, 0) BETWEEN 100 AND 500 THEN 'Vàng'
        ELSE 'Bạc'
    END AS Xep_Hang

FROM Users;
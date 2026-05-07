/** 1. TẠI SAO BẠN B (NOT EXISTS) CHIẾN THẮNG?
 * - Cơ chế Short-circuit (Dừng sớm): Khác với NOT IN phải quét toàn bộ danh sách, 
 * EXISTS chỉ quan tâm đến sự tồn tại. Ngay khi tìm thấy DÒNG ĐẦU TIÊN thỏa mãn 
 * trong bảng Payments, nó sẽ lập tức dừng quét và trả về kết quả (TRUE).
 * - Hiệu năng trên Big Data: Với 5 triệu học viên, việc "dừng sớm" giúp tiết kiệm 
 * hàng tỷ phép toán so sánh cho CPU, tránh việc treo hệ thống khi xử lý bảng lớn.
 * - An toàn với dữ liệu NULL: NOT IN sẽ trả về tập rỗng nếu bảng con có chứa giá trị 
 * NULL (một lỗi logic kinh điển). NOT EXISTS hoàn toàn miễn nhiễm với bẫy này.
 *
 * 2. CƠ CHẾ VẬN HÀNH:
 * - Đây là "Truy vấn lồng tương quan" (Correlated Subquery). Với mỗi học viên ở 
 * bảng cha (Students), SQL sẽ kiểm tra nhanh sự tồn tại ở bảng con (Payments).
 */

SELECT 
    S.email
FROM 
    Students AS S
WHERE 
    -- Chỉ lấy học viên nếu KHÔNG TỒN TẠI bản ghi thanh toán nào trong năm 2024
    NOT EXISTS (
        SELECT 1 
        FROM Payments AS P 
        WHERE 
            -- Kết nối tương quan giữa mã học viên ở 2 bảng
            P.student_id = S.id 
            -- Lọc trong phạm vi năm 2024 theo yêu cầu Marketing
            AND P.payment_date BETWEEN '2024-01-01' AND '2024-12-31'
    );


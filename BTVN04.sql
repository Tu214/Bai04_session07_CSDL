create database session07_sql;
use session07_sql;

/*
1. Khám nghiệm tử thi: Cạm bẫy Logic của NOT IN và NULL
Tại sao NOT IN lại sụp đổ khi gặp dù chỉ một giá trị NULL? Câu trả lời nằm ở cách SQL xử lý logic 3 giá trị (True, False, Unknown).
Điểm mấu chốt: Trong SQL, bất kỳ phép so sánh nào với NULL (như $id \neq \text{NULL}$) đều trả về kết quả là UNKNOWN.Hệ quả: Theo bảng chân trị của toán tử AND,
nếu một thành phần trong chuỗi là UNKNOWN, thì toàn bộ biểu thức không bao giờ có thể trả về TRUE.Nếu id khớp với 1 hoặc 2: Kết quả là FALSE.
Nếu id không khớp với bất kỳ số nào: Kết quả là UNKNOWN.Vì mệnh đề WHERE chỉ trả về các dòng có kết quả là TRUE, nên khi gặp NULL, toàn bộ kết quả biến mất, dẫn đến "tập hợp rỗng".
*/

/*
2. Giải pháp kiến trúc: Vá lỗi Subquery
Giải pháp (Vá lỗi trực tiếp): Ép Subquery không được phép trả về giá trị NULL.
*/

-- Thực thi

SELECT * FROM Courses
WHERE id NOT IN (
    SELECT course_id 
    FROM Enrollments 
    WHERE course_id IS NOT NULL -- Vá lỗ hổng tại đây
);
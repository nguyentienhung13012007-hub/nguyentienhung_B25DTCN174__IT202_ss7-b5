-- Nếu dùng GROUP BY + AVG() thông thường:

-- SQL sẽ gom nhóm → mất dữ liệu chi tiết từng dòng
-- Kết quả chỉ còn 1 dòng hoặc theo nhóm, không còn từng khóa học riêng lẻ
--  cách giải : Scalar Subquery = một truy vấn con trả về DUY NHẤT 1 giá trị
--  sửa :
SELECT 
    title,
    price,
    price - (SELECT AVG(price) FROM Courses) AS Price_Difference
FROM Courses;
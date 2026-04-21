/* Thiết kế I/O: để đếm các đơn hàng có trạng thái 
cụ thể ngay trong cùng 1 nhóm user_id mà k ảnh 
hưởng đến việc tính tổng các đơn hàng khác, chúng 
ta sd kỹ thuật Hàm tổng hợp kết hợp với cấu trúc 
rẽ nhánh
- sd hàm CASE WHEN bên trong hàm SUM or COUNT
- với mỗi dòng dữ liệu, câu lệnh CASE WHEN status = 
'CANCELLED' THEN 1 ELSE 0 END sẽ trả về giá trị 1 
nếu điều kiện đúng và 0 nếu sai. Khi bao bọc hàm
SUM hệ thống sẽ cộng tất cả các số 1 này lại, kq
chính là tổng số đơn bị hủy của người dùng đó */

-- Thực thi: 
SELECT user_id, COUNT(*) AS total_bookings, SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) AS total_cancelled
FROM bookings
GROUP BY user_id
HAVING COUNT(*) >= 10 AND SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) > 5;

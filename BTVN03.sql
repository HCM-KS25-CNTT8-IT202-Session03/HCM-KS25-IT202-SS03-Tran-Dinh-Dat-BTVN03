CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    fullname VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50),
    lastpurchasedate DATE, -- Ngày mua hàng cuối cùng
    status VARCHAR(20),    -- Trạng thái tài khoản (Active, Locked...)
    gender VARCHAR(10),
    dateofbirth DATE,
    points INT,
    address VARCHAR(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO customers (fullname, email, city, lastpurchasedate, status) VALUES
('Nguyễn Văn A', 'anv@gmail.com', 'Hà Nội', '2025-05-20', 'Active'), -- Khách tiềm năng
('Trần Thị B', 'btt@gmail.com', 'Hà Nội', '2026-02-10', 'Active'), -- Mới mua (loại)
('Lê Văn C', NULL, 'Hà Nội', '2025-01-15', 'Active'),            -- Lỗi: Không có Email
('Phạm Minh D', 'dpm@gmail.com', 'Hà Nội', '2024-12-01', 'Locked'), -- Lỗi: Tài khoản bị khóa
('Hoàng An E', 'eha@gmail.com', 'TP HCM', '2025-03-01', 'Active');

/*
Input cần quét:
Dữ liệu được lấy từ bảng customers,vì đây là bảng chứa toàn bộ thông tin khách hàng như họ tên,
email,thành phố, ngày mua cuối, trạng thái tài khoản,...

Để lọc đúng yêu cầu của giám đốc, cần sử dụng các cột sau:
city → xác định khách hàng ở Hà Nội
lastpurchasedate → kiểm tra đã không mua hàng hơn 6 tháng tính từ 01/04/2026
email → loại các khách hàng không có email (NULL)
status → loại tài khoản bị khóa (Locked)
Output cần trả ra:
Giám đốc chỉ yêu cầu danh sách:
fullname
email
Hai cột này đủ để đưa vào hệ thống gửi mail tự động.
Trong bài toán này, SELECT * là sai vì:

Lấy thừa dữ liệu không cần thiết,
làm tăng chi phí xử lý và gây nghẽn hệ thống khi bảng có hàng triệu bản ghi.
Do đó phải chỉ định đúng cột cần lấy:  
SELECT fullname,email
*/

/*
Thứ nhất,khách hàng phải thuộc khu vực Hà Nội,nên cần kiểm tra cột city bằng giá trị 'Hà Nội'.

Thứ hai,khách hàng phải không mua hàng hơn 6 tháng tính từ ngày 01/04/2026. 
Nghĩa là ngày mua cuối cùng phải trước ngày 01/10/2025.
Vì vậy cần điều kiện lastpurchasedate < '2025-10-01'.

Thứ ba,chỉ chọn những khách hàng có email để hệ thống Marketing gửi thư tự động, 
nên cột email không được để trống. 
Cần dùng điều kiện email IS NOT NULL.

Thứ tư,phải loại bỏ các tài khoản đang bị khóa để tránh lỗi hệ thống và không gửi mail sai đối tượng. 
Vì vậy cần điều kiện status <> 'Locked' hoặc status = 'Active'.
WHERE city = 'Hà Nội'
AND lastpurchasedate < '2025-10-01'
AND email IS NOT NULL
AND status = 'Active'
*/

SELECT fullname,email FROM customers
WHERE city = 'Hà Nội'
AND lastpurchasedate < '2025-10-01'
AND email NOT NULL
AND status = 'Active';

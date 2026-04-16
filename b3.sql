-- phân tích
-- các cột cần dùng để lọc: city, LastPurchaseDate,Status,Email
-- output ra cần: fullname, email

-- select sẽ là bẫy dữ liệu vì trong bảng có rất nhiều cột bản ghi nên select sẽ:
-- đọc toàn bộ dữ liệu, từ đó sẽ gây tăng bộ nhớ và làm nghẽn cổ chai hệ thống.

-- điều kiện lọc: 1. khách hàng ở hà nội, 2. không mua hàng hơn 6 tháng, 3.không bị khóa tài khoản, 4. có email
-- cta nên dùng select và where để lọc

-- sửa code 

SELECT FullName, Email FROM CUSTOMERS
WHERE 
    (City = N'Hà Nội' AND LastPurchaseDate < '2025-10-01' AND Status = 'Active' AND Email IS NOT NULL);
    
-- and là toán tử logic dùng để lọc nhiều điều kiện thỏa mãn
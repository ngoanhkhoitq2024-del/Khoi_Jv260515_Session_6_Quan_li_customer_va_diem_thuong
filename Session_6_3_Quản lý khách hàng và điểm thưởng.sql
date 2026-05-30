CREATE TABLE Customer (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(20),
    points INT
);
-- 1. Thêm 7 khách hàng (trong đó có 1 người không có email)
INSERT INTO Customer (name, email, phone, points)
VALUES ('Nguyen Van An', 'an@example.com', '0901234567', 120),
       ('Tran Thi Binh', 'binh@example.com', '0912345678', 200),
       ('Le Hoang Nam', 'nam@example.com', '0923456789', 150),
       ('Pham Thi Lan', NULL, '0934567890', 80), -- khách hàng không có email
       ('Do Minh Khoa', 'khoa@example.com', '0945678901', 300),
       ('Hoang Anh Tuan', 'tuan@example.com', '0956789012', 250),
       ('Nguyen Thi Mai', 'mai@example.com', '0967890123', 180);

-- 2. Truy vấn danh sách tên khách hàng duy nhất (DISTINCT)
SELECT DISTINCT name
FROM Customer;
-- 3. Tìm các khách hàng chưa có email (IS NULL)
SELECT * FROM Customer
WHERE email IS NULL;
-- 4. Hiển thị 3 khách hàng có điểm thưởng cao nhất, bỏ qua khách hàng cao điểm nhất (gợi ý: dùng OFFSET)
SELECT * FROM Customer
ORDER BY points DESC
LIMIT 3 OFFSET 1;
-- 5. Sắp xếp danh sách khách hàng theo tên giảm dần
SELECT *
FROM Customer
ORDER BY name DESC;

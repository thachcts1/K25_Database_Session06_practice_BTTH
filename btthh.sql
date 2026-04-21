CREATE DATABASE Baitaptonghop;
USE Baitaptonghop;

-- Bảng khách hàng
CREATE TABLE Users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    user_name VARCHAR(100 ) NOT NULL
);

-- Bảng khách sạn
CREATE TABLE Hotels (
    hotel_id INT PRIMARY KEY AUTO_INCREMENT,
    hotel_name VARCHAR(100) NOT NULL,
    star_rating INT -- hạng sao của khách sạn
);

-- Bảng đặt phòng
CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    hotel_id INT,
    total_price BIGINT,
    status VARCHAR(20),
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (hotel_id) REFERENCES Hotels(hotel_id)
);

INSERT INTO Users (user_name) VALUES
('Nguyễn Văn A'),
('Trần Thị B'),
('Lê Văn C'),
('Phạm Văn D');

INSERT INTO Hotels (hotel_name, star_rating) VALUES
('Vinpearl Resort', 5),
('InterContinental', 5),
('Novotel', 4),
('Ibis Hotel', 3);

INSERT INTO Bookings (user_id, hotel_id, total_price, status) VALUES
-- Nguyễn Văn A 
(1, 1, 30000000, 'COMPLETED'),
(1, 2, 25000000, 'COMPLETED'),  
(1, 3, 20000000, 'COMPLETED'),
-- Trần Thị B 
(2, 1, 40000000, 'COMPLETED'),
(2, 1, -5000000, 'COMPLETED'), 
(2, 4, 15000000, 'COMPLETED'),
-- Lê Văn C 
(3, 2, 20000000, 'COMPLETED'),
(3, 3, 10000000, 'PENDING'),   
-- Phạm Văn D 
(4, 3, 60000000, 'COMPLETED'),
(4, 4, 10000000, 'COMPLETED');
/*
GROUP BY đúng để 1 khách có nhiều dòng
GROUP BY u.user_id → phân biệt từng khách
GROUP BY h.star_rating → tách theo từng hạng sao
GROUP BY u.user_name → để SELECT không lỗi
Mỗi dòng = 1 khách + 1 hạng sao
1 khách có thể xuất hiện nhiều dòng (4⭐, 5⭐,...)
*/
SELECT u.user_name AS customer_name,h.star_rating, SUM(b.total_price) AS total_spent
FROM Users u
JOIN Bookings b 
    ON u.user_id = b.user_id
JOIN Hotels h 
    ON b.hotel_id = h.hotel_id
WHERE b.status = 'COMPLETED' AND b.total_price > 0
GROUP BY u.user_id, u.user_name, h.star_rating
HAVING SUM(b.total_price) > 50000000
ORDER BY h.star_rating DESC, total_spent DESC;


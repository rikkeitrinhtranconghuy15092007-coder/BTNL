CREATE TABLE movies (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255),
    duration_minutes INT,
    age_restriction INT DEFAULT 0
);

CREATE TABLE rooms (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    max_seats INT,
    -- Trạng thái mặc định là active
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE showtimes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    movie_id INT,
    room_id INT,
    show_time DATETIME,
    ticket_price INT CHECK (ticket_price >= 0),
    
    FOREIGN KEY (movie_id) REFERENCES movies(id),
    FOREIGN KEY (room_id) REFERENCES rooms(id)
);

CREATE TABLE bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    showtime_id INT,
    customer_name VARCHAR(100),
    phone VARCHAR(20),
    booking_date DATETIME,
    
    -- Khóa ngoại nối sang bảng showtimes
    FOREIGN KEY (showtime_id) REFERENCES showtimes(id)
);

INSERT INTO movies (title, duration_minutes, age_restriction) VALUES 
('Lật Mặt 7: Một Điều Ước', 138, 13),
('Mai (Phim Tết)', 131, 18), -- Phim giới hạn 18 tuổi
('Doraemon: Bản giao hưởng của Nobita', 115, 0),
('Godzilla x Kong: Đế Chế Mới', 115, 13);


INSERT INTO rooms (name, max_seats, status) VALUES 
('Phòng Chiếu 01', 120, 'active'),
('Phòng Chiếu 02', 150, 'active'),
('Phòng Chiếu 03 (VIP)', 50, 'maintenance'); -- Phòng đang bảo trì


INSERT INTO showtimes (movie_id, room_id, show_time, ticket_price) VALUES 
(1, 1, '2024-05-01 09:00:00', 80000),
(2, 2, '2024-05-01 20:00:00', 95000),
(3, 1, '2024-05-02 10:30:00', 75000),
(4, 2, '2024-05-02 14:00:00', 85000),
(1, 2, '2024-05-02 18:00:00', 80000);


INSERT INTO bookings (showtime_id, customer_name, phone, booking_date) VALUES 
(1, 'Nguyễn Văn Anh', '0912345001', NOW()),
(1, 'Trần Thị Bình', '0912345002', NOW()),
(2, 'Lê Văn Cường', '0912345003', NOW()),
(2, 'Phạm Minh Đức', '0912345004', NOW()),
(3, 'Đỗ Hoàng Em', '0912345005', NOW()),
(3, 'Vũ Kim Hải', '0912345006', NOW()),
(4, 'Lý Phương Linh', '0912345007', NOW()),
(4, 'Ngô Gia Nam', '0912345008', NOW()),
(5, 'Bùi Tuyết Oanh', '0912345009', NOW()),
(5, 'Trịnh Công Phát', '0912345010', NOW());


SELECT * FROM movies;
SELECT * FROM rooms;
SELECT * FROM showtimes;
SELECT * FROM bookings;

UPDATE rooms 
SET status = 'maintenance' 
WHERE id = 1;

UPDATE showtimes 
SET room_id = 2 
WHERE room_id = 1;

DELETE FROM bookings 
WHERE phone = '0987654321';

DELETE FROM bookings 
WHERE showtime_id IN (SELECT id FROM showtimes WHERE movie_id = 3);

DELETE FROM showtimes 
WHERE movie_id = 3;

DELETE FROM movies 
WHERE id = 3;

SELECT * FROM rooms;   
SELECT * FROM showtimes;
SELECT * FROM bookings;   
SELECT * FROM movies;     

SELECT * 
FROM movies 
WHERE duration_minutes BETWEEN 90 AND 120;

SELECT * 
FROM bookings 
WHERE showtime_id = 2 
ORDER BY booking_date DESC;

SELECT * 
FROM movies 
WHERE age_restriction = 18 OR duration_minutes > 150;

SELECT * 
FROM showtimes 
WHERE ticket_price > 100000 
  AND MONTH(show_time) = MONTH(CURRENT_DATE()) 
  AND YEAR(show_time) = YEAR(CURRENT_DATE());

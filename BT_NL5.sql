CREATE DATABASE CineMagic;
USE CineMagic;

CREATE TABLE movies (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    duration_minutes INT NOT NULL CHECK (duration_minutes > 0),
    age_restriction INT DEFAULT 0 CHECK (age_restriction IN (0, 13, 16, 18))
);

CREATE TABLE rooms (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    max_seats INT NOT NULL CHECK (max_seats > 0),
    status VARCHAR(20) DEFAULT 'active' CHECK (status IN ('active', 'maintenance'))
);

CREATE TABLE showtimes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    movie_id INT NOT NULL,
    room_id INT NOT NULL,
    show_time DATETIME NOT NULL,
    ticket_price DECIMAL(10, 2) NOT NULL CHECK (ticket_price >= 0),
    FOREIGN KEY (movie_id) REFERENCES movies(id) ON DELETE CASCADE,
    FOREIGN KEY (room_id) REFERENCES rooms(id) ON DELETE CASCADE
);

CREATE TABLE bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    showtime_id INT NOT NULL,
    customer_name VARCHAR(255) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    booking_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (showtime_id) REFERENCES showtimes(id) ON DELETE CASCADE
);
INSERT INTO movies (title, duration_minutes, age_restriction) VALUES 
('Avengers: Doomsday', 150, 13),
('Thanh Gươm Diệt Quỷ: Pháo Đài Vô Cực', 120, 16),
('John Wick: Origins', 110, 18), 
('Frieren: Hành Trình Kết Thúc', 105, 0);

INSERT INTO rooms (name, max_seats, status) VALUES 
('Phòng 01 - IMAX', 300, 'active'),
('Phòng 02 - Gold Class', 50, 'active'),
('Phòng 03 - Standard', 150, 'maintenance'); 

INSERT INTO showtimes (movie_id, room_id, show_time, ticket_price) VALUES 
(1, 1, '2026-05-02 18:00:00', 150000), 
(2, 1, '2026-05-02 21:00:00', 120000), 
(3, 2, '2026-05-02 19:30:00', 250000), 
(4, 2, '2026-05-02 17:00:00', 100000), 
(1, 2, '2026-05-02 22:00:00', 200000); 


INSERT INTO bookings (showtime_id, customer_name, phone) VALUES 
(1, 'Huỳnh Anh Tuấn', '0912345678'),
(1, 'Nguyễn Văn Minh', '0922334455'),
(2, 'Trần Thị Thanh', '0933445566'),
(2, 'Phạm Hoàng Nam', '0944556677'),
(3, 'Lê Văn Tám', '0955667788'),
(3, 'Đặng Thu Thảo', '0966778899'),
(4, 'Bùi Tiến Dũng', '0977889900'),
(4, 'Ngô Mỹ Linh', '0988990011'),
(5, 'Vũ Đức Trọng', '0999001122'),
(5, 'Đỗ Kim Anh', '0900112233');
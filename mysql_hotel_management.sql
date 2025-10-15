CREATE DATABASE HotelDB;

-- Use the database
USE HotelDB;
-- Create table for rooms
CREATE TABLE Rooms (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    room_number VARCHAR(10) NOT NULL,
    room_type VARCHAR(20),
    status VARCHAR(10) DEFAULT 'Available',
    price DECIMAL(10,2)
);
-- Create table for bookings
CREATE TABLE Bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(50) NOT NULL,
    room_id INT,
    check_in DATE,
    check_out DATE,
    FOREIGN KEY (room_id) REFERENCES Rooms(room_id)
);
ALTER TABLE Bookings
ADD complementary_items VARCHAR(255);
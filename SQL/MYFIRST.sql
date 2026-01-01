- Step 1: Create the database
CREATE DATABASE IF NOT EXISTS hotelbooking1;

-- Step 2: Select the database
USE hotelbooking1;

-- Step 3: Create the tables
CREATE TABLE Hotel (
    hotelNo INT(3) PRIMARY KEY, 
    hotelName CHAR(20), 
    city CHAR(20)
);

CREATE TABLE Room (
    roomNo INT(3), 
    hotelNo INT(3), 
    type CHAR(20), 
    price DECIMAL(5,2),
    PRIMARY KEY (roomNo, hotelNo),
    FOREIGN KEY (hotelNo) REFERENCES Hotel(hotelNo)
);

CREATE TABLE Guest (
    guestNo INT(3) PRIMARY KEY, 
    guestName CHAR(20), 
    guestAddress CHAR(50)
);

CREATE TABLE Booking (
    hotelNo INT(3), 
    guestNo INT(3), 
    dateFrom DATE, 
    dateTo DATE, 
    roomNo INT(3),
    PRIMARY KEY (hotelNo, roomNo, dateFrom),
    FOREIGN KEY (hotelNo) REFERENCES Hotel(hotelNo),
    FOREIGN KEY (guestNo) REFERENCES Guest(guestNo),
    FOREIGN KEY (roomNo) REFERENCES Room(roomNo)
);

-- Step 4: Insert data into the tables
INSERT INTO Hotel VALUES
(101, 'Grosvenor', 'London'),
(102, 'Swallow', 'London'),
(201, 'Waldorf Astoria', 'New York'),
(202, 'Plaza', 'New York'),
(401, 'Sofitel', 'Minneapolis');

INSERT INTO Room VALUES
(201, 101, 'Single', 30),
(202, 101, 'Double', 40),
(203, 101, 'Single', 30),
(204, 101, 'Double', 40),
(205, 101, 'Double', 40),
(206, 101, 'Suite', 100),
(201, 102, 'Single', 25),
(202, 102, 'Double', 30),
(203, 102, 'Single', 25),
(204, 102, 'Double', 30),
(205, 102, 'Double', 30),
(206, 102, 'Suite', 80),
(201, 201, 'Single', 80),
(202, 201, 'Double', 100),
(203, 201, 'Single', 80),
(204, 201, 'Double', 100),
(205, 201, 'Double', 100),
(206, 201, 'Suite', 300);

INSERT INTO Guest VALUES
(40, 'John Smith', '10 E 42 St, New York, NY'),
(41, 'Mary Jones', '110 Elm St, Garden City, NY'),
(52, 'Thomas Smith', '40-40 172 St, Flushing, NY'),
(53, 'Joseph Schmo', '1052 E 85 St, Brooklyn, NY'),
(60, 'Ima Sample', '3010 Broadway, New York, NY'),
(61, 'Shesa Sample', '2510 Utica Ave, Minneapolis, MN'),
(62, 'George Seaver', '41 Arschloch Rd, Greenwich, CT'),
(63, 'Jerome Koosman', '54 Morris Ave, Stillwater, MN');

INSERT INTO Booking VALUES
(101, 40, '2013-10-12', '2013-10-14', 201),
(101, 52, '2013-10-12', '2013-10-13', 204),
(101, 63, '2013-10-24', '2013-10-27', 206),
(201, 40, '2013-10-24', '2013-10-26', 205),
(201, 40, '2013-10-31', '2013-11-02', 203),
(201, 52, '2013-10-28', '2013-10-31', 201);

SELECT Room.roomNo, Room.type, Room.price, Guest.guestName 
FROM Room
JOIN Booking ON Room.roomNo = Booking.roomNo AND Room.hotelNo = Booking.hotelNo
JOIN Guest ON Booking.guestNo = Guest.guestNo
JOIN Hotel ON Room.hotelNo = Hotel.hotelNo
WHERE Hotel.hotelName = 'Grosvenor';
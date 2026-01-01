-- Create and use the database
CREATE DATABASE hotelbooking1;
USE hotelbooking1;

-- Create Hotel table
CREATE TABLE Hotel (
    hotelNo INT PRIMARY KEY, 
    hotelName CHAR(20), 
    city CHAR(20)
);

-- Insert data into Hotel table
INSERT INTO Hotel VALUES
(101, 'Grosvenor', 'London'),
(102, 'Swallow', 'London'),
(201, 'Waldorf Astoria', 'New York'),
(202, 'Plaza', 'New York'),
(401, 'Sofitel', 'Minneapolis');

-- Create Room table
CREATE TABLE Room (
    roomNo INT, 
    hotelNo INT, 
    type CHAR(20), 
    price DECIMAL(5,2),
    PRIMARY KEY (roomNo, hotelNo),
    FOREIGN KEY (hotelNo) REFERENCES Hotel(hotelNo)
);

-- Insert data into Room table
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

-- Create Guest table
CREATE TABLE Guest (
    guestNo INT PRIMARY KEY, 
    guestName CHAR(20), 
    guestAddress CHAR(50)
);

-- Insert data into Guest table
INSERT INTO Guest VALUES
(40, 'John Smith', '10 E 42 St, New York, NY'),
(41, 'Mary Jones', '110 Elm St, Garden City, NY'),
(52, 'Thomas Smith', '40-40 172 St, Flushing, NY'),
(53, 'Joseph Schmo', '1052 E 85 St, Brooklyn, NY'),
(60, 'Ima Sample', '3010 Broadway, New York, NY'),
(61, 'Shesa Sample', '2510 Utica Ave, Minneapolis, MN'),
(62, 'George Seaver', '41 Arschloch Rd, Greenwich, CT'),
(63, 'Jerome Koosman', '54 Morris Ave, Stillwater, MN');

-- Create Booking table
CREATE TABLE Booking (
    hotelNo INT, 
    guestNo INT, 
    dateFrom DATE, 
    dateTo DATE, 
    roomNo INT,
    PRIMARY KEY (hotelNo, roomNo, dateFrom),
    FOREIGN KEY (hotelNo) REFERENCES Hotel(hotelNo),
    FOREIGN KEY (guestNo) REFERENCES Guest(guestNo),
    FOREIGN KEY (roomNo) REFERENCES Room(roomNo)
);

-- Insert data into Booking table
INSERT INTO Booking VALUES
(101, 40, '2013-10-12', '2013-10-14', 201),
(101, 52, '2013-10-12', '2013-10-13', 204),
(101, 63, '2013-10-24', '2013-10-27', 206),
(201, 40, '2013-10-24', '2013-10-26', 205),
(201, 40, '2013-10-31', '2013-11-02', 203),
(201, 52, '2013-10-28', '2013-10-31', 201);

-- Select all data from the Hotel table to verify insertion
SELECT * FROM Hotel;

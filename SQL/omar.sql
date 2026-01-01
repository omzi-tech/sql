USE fitandlab;

-- Create tables
CREATE TABLE `Instructor` (
  `InstructorID` int PRIMARY KEY,
  `Name` varchar(255),
  `Certification` varchar(255),
  `Specialization` varchar(255),
  `Schedule` varchar(255),
  `Revenue` float
);

CREATE TABLE `Member` (
  `MemberID` int PRIMARY KEY,
  `Name` varchar(255),
  `Address` varchar(255),
  `Email` varchar(255),
  `Phone` varchar(255),
  `EmergencyContact` varchar(255),
  `MembershipType` varchar(255),
  `BrandAffiliation` varchar(255),
  `Points` int,
  `ReferralID` int
);

CREATE TABLE `Class` (
  `ClassID` int PRIMARY KEY,
  `ClassName` varchar(255),
  `BrandIndicator` varchar(255),
  `IntensityLevel` varchar(255),
  `InstructorID` int,
  FOREIGN KEY (`InstructorID`) REFERENCES `Instructor` (`InstructorID`) ON DELETE CASCADE
);

CREATE TABLE `Equipment` (
  `EquipmentID` int PRIMARY KEY,
  `EquipmentName` varchar(255),
  `RentalRate` float,
  `RentalType` varchar(255),
  `Status` varchar(255)
);

CREATE TABLE `Rental` (
  `RentalID` int PRIMARY KEY,
  `RentalDate` datetime,
  `ReturnDate` datetime,
  `MemberID` int,
  `EquipmentID` int
);

CREATE TABLE `Attendance` (
  `AttendanceID` int PRIMARY KEY,
  `ClassID` int,
  `MemberID` int,
  `AttendanceDate` datetime
);

CREATE TABLE `Payment` (
  `PaymentID` int PRIMARY KEY,
  `PaymentDate` datetime,
  `Amount` float,
  `MemberID` int
);

CREATE TABLE `Package` (
  `PackageID` int PRIMARY KEY,
  `PackageName` varchar(255),
  `BrandIndicator` varchar(255),
  `NumberOfClasses` int,
  `Price` float
);

CREATE TABLE `PersonalTraining` (
  `SessionID` int PRIMARY KEY,
  `MemberID` int,
  `InstructorID` int,
  `SessionDate` datetime,
  `PointsEarned` int
);

CREATE TABLE `Merchandise` (
  `MerchandiseID` int PRIMARY KEY,
  `Name` varchar(255),
  `Price` float,
  `Inventory` int
);

CREATE TABLE `PointActivity` (
  `PointActivityID` int PRIMARY KEY,
  `MemberID` int,
  `Points` int,
  `ActivityDate` datetime,
  `ActivityType` varchar(255)
);

CREATE TABLE `Friend` (
  `FriendID` int PRIMARY KEY,
  `ReferrerMemberID` int,
  `MembershipType` varchar(255),
  `PointsEarned` int
);

-- Add foreign keys
ALTER TABLE `Class` ADD FOREIGN KEY (`InstructorID`) REFERENCES `Instructor` (`InstructorID`);

ALTER TABLE `Rental` ADD FOREIGN KEY (`MemberID`) REFERENCES `Member` (`MemberID`);

ALTER TABLE `Rental` ADD FOREIGN KEY (`EquipmentID`) REFERENCES `Equipment` (`EquipmentID`);

ALTER TABLE `Attendance` ADD FOREIGN KEY (`ClassID`) REFERENCES `Class` (`ClassID`);

ALTER TABLE `Attendance` ADD FOREIGN KEY (`MemberID`) REFERENCES `Member` (`MemberID`);

ALTER TABLE `Payment` ADD FOREIGN KEY (`MemberID`) REFERENCES `Member` (`MemberID`);

ALTER TABLE `PersonalTraining` ADD FOREIGN KEY (`MemberID`) REFERENCES `Member` (`MemberID`);

ALTER TABLE `PersonalTraining` ADD FOREIGN KEY (`InstructorID`) REFERENCES `Instructor` (`InstructorID`);

ALTER TABLE `PointActivity` ADD FOREIGN KEY (`MemberID`) REFERENCES `Member` (`MemberID`);

ALTER TABLE `Friend` ADD FOREIGN KEY (`ReferrerMemberID`) REFERENCES `Member` (`MemberID`);

-- Insert sample data into tables
INSERT INTO `Instructor` (`InstructorID`, `Name`, `Certification`, `Specialization`, `Schedule`, `Revenue`)
VALUES
(1, 'John Doe', 'Certified Personal Trainer', 'Weight Training', 'MWF 9-11 AM', 4500.00),
(2, 'Jane Smith', 'Certified Yoga Instructor', 'Yoga', 'TTh 5-7 PM', 3200.00),
(3, 'Mike Johnson', 'Certified Pilates Instructor', 'Pilates', 'MWF 8-10 AM', 2800.00),
(4, 'Emily Davis', 'Certified Zumba Instructor', 'Zumba', 'TTh 6-8 PM', 3400.00),
(5, 'Chris Brown', 'Certified CrossFit Trainer', 'CrossFit', 'MWF 7-9 AM', 3700.00),
(6, 'Sarah Wilson', 'Certified Spin Instructor', 'Spin', 'TTh 5-7 AM', 2900.00),
(7, 'David White', 'Certified Aerobics Instructor', 'Aerobics', 'MWF 10-12 AM', 3100.00),
(8, 'Laura Harris', 'Certified Kickboxing Instructor', 'Kickboxing', 'TTh 8-10 PM', 3300.00),
(9, 'James Lewis', 'Certified Strength Trainer', 'Strength Training', 'MWF 5-7 PM', 4000.00),
(10, 'Olivia Clark', 'Certified Dance Instructor', 'Dance', 'TTh 7-9 PM', 3600.00);

INSERT INTO `Member` (`MemberID`, `Name`, `Address`, `Email`, `Phone`, `EmergencyContact`, `MembershipType`, `BrandAffiliation`, `Points`, `ReferralID`)
VALUES
(1, 'Alice Johnson', '123 Main St', 'alice@example.com', '555-1234', 'Bob Johnson', 'Gold', 'BrandA', 100, NULL),
(2, 'Bob Brown', '456 Elm St', 'bob@example.com', '555-5678', 'Alice Brown', 'Silver', 'BrandB', 200, 1),
(3, 'Charlie Wilson', '789 Oak St', 'charlie@example.com', '555-9012', 'Diana Wilson', 'Gold', 'BrandA', 150, 2),
(4, 'Diana Green', '321 Pine St', 'diana@example.com', '555-3456', 'Charlie Green', 'Silver', 'BrandB', 80, 3),
(5, 'Eve White', '654 Maple St', 'eve@example.com', '555-7890', 'Frank White', 'Gold', 'BrandA', 120, 4),
(6, 'Frank Black', '987 Birch St', 'frank@example.com', '555-4321', 'Grace Black', 'Silver', 'BrandB', 60, 5),
(7, 'Grace Clark', '147 Cedar St', 'grace@example.com', '555-6543', 'Henry Clark', 'Gold', 'BrandA', 130, 6),
(8, 'Henry Adams', '258 Spruce St', 'henry@example.com', '555-8765', 'Ivy Adams', 'Silver', 'BrandB', 70, 7),
(9, 'Ivy Davis', '369 Redwood St', 'ivy@example.com', '555-0987', 'Jack Davis', 'Gold', 'BrandA', 140, 8),
(10, 'Jack Harris', '741 Palm St', 'jack@example.com', '555-2109', 'Kate Harris', 'Silver', 'BrandB', 50, 9),
(11, 'Kate Lewis', '852 Cypress St', 'kate@example.com', '555-3210', 'Liam Lewis', 'Gold', 'BrandA', 160, 10),
(12, 'Liam White', '963 Sequoia St', 'liam@example.com', '555-4321', 'Mia White', 'Silver', 'BrandB', 90, 11),
(13, 'Mia Brown', '174 Magnolia St', 'mia@example.com', '555-5432', 'Noah Brown', 'Gold', 'BrandA', 110, 12),
(14, 'Noah Green', '285 Dogwood St', 'noah@example.com', '555-6543', 'Olivia Green', 'Silver', 'BrandB', 40, 13),
(15, 'Olivia Black', '396 Poplar St', 'olivia@example.com', '555-7654', 'Paul Black', 'Gold', 'BrandA', 90, 14),
(16, 'Paul Adams', '507 Willow St', 'paul@example.com', '555-8765', 'Quinn Adams', 'Silver', 'BrandB', 30, 15),
(17, 'Quinn Clark', '618 Ash St', 'quinn@example.com', '555-9876', 'Ryan Clark', 'Gold', 'BrandA', 70, 16),
(18, 'Ryan Harris', '729 Fir St', 'ryan@example.com', '555-0987', 'Sophia Harris', 'Silver', 'BrandB', 20, 17),
(19, 'Sophia Lewis', '830 Redwood St', 'sophia@example.com', '555-2109', 'Tyler Lewis', 'Gold', 'BrandA', 50, 18),
(20, 'Tyler White', '941 Oak St', 'tyler@example.com', '555-3210', 'Uma White', 'Silver', 'BrandB', 10, 19);

INSERT INTO `Class` (`ClassID`, `ClassName`, `BrandIndicator`, `IntensityLevel`, `InstructorID`)
VALUES
(1, 'Yoga Basics', 'BrandA', 'Low', 2),
(2, 'Advanced Weight Training', 'BrandB', 'High', 1),
(3, 'Pilates', 'BrandA', 'Medium', 3),
(4, 'Zumba', 'BrandB', 'High', 4),
(5, 'CrossFit', 'BrandA', 'High', 5),
(6, 'Spin', 'BrandB', 'Medium', 6),
(7, 'Aerobics', 'BrandA', 'Medium', 7),
(8, 'Kickboxing', 'BrandB', 'High', 8),
(9, 'Strength Training', 'BrandA', 'High', 9),
(10, 'Dance', 'BrandB', 'Low', 10);

INSERT INTO `Equipment` (`EquipmentID`, `EquipmentName`, `RentalRate`, `RentalType`, `Status`)
VALUES
(1, 'Treadmill', 15.00, 'Hourly', 'Available'),
(2, 'Dumbbells', 5.00, 'Daily', 'Rented'),
(3, 'Stationary Bike', 10.00, 'Hourly', 'Available'),
(4, 'Kettlebells', 7.00, 'Daily', 'Rented'),
(5, 'Resistance Bands', 3.00, 'Daily', 'Available'),
(6, 'Rowing Machine', 12.00, 'Hourly', 'Available'),
(7, 'Elliptical', 14.00, 'Hourly', 'Rented'),
(8, 'Medicine Ball', 6.00, 'Daily', 'Available'),
(9, 'Yoga Mat', 2.00, 'Daily', 'Available'),
(10, 'Jump Rope', 1.00, 'Daily', 'Rented');

INSERT INTO `Rental` (`RentalID`, `RentalDate`, `ReturnDate`, `MemberID`, `EquipmentID`)
VALUES
(1, '2024-07-01 10:00:00', '2024-07-01 12:00:00', 1, 1),
(2, '2024-07-02 09:00:00', '2024-07-02 18:00:00', 2, 2),
(3, '2024-07-03 11:00:00', '2024-07-03 13:00:00', 3, 3),
(4, '2024-07-04 08:00:00', '2024-07-04 17:00:00', 4, 4),
(5, '2024-07-05 07:00:00', '2024-07-05 16:00:00', 5, 5),
(6, '2024-07-06 10:00:00', '2024-07-06 12:00:00', 6, 6),
(7, '2024-07-07 09:00:00', '2024-07-07 18:00:00', 7, 7),
(8, '2024-07-08 11:00:00', '2024-07-08 13:00:00', 8, 8),
(9, '2024-07-09 08:00:00', '2024-07-09 17:00:00', 9, 9),
(10, '2024-07-10 07:00:00', '2024-07-10 16:00:00', 10, 10);

INSERT INTO `Attendance` (`AttendanceID`, `ClassID`, `MemberID`, `AttendanceDate`)
VALUES
(1, 1, 1, '2024-07-01 09:00:00'),
(2, 2, 2, '2024-07-02 09:00:00'),
(3, 3, 3, '2024-07-03 09:00:00'),
(4, 4, 4, '2024-07-04 09:00:00'),
(5, 5, 5, '2024-07-05 09:00:00'),
(6, 6, 6, '2024-07-06 09:00:00'),
(7, 7, 7, '2024-07-07 09:00:00'),
(8, 8, 8, '2024-07-08 09:00:00'),
(9, 9, 9, '2024-07-09 09:00:00'),
(10, 10, 10, '2024-07-10 09:00:00');

INSERT INTO `Payment` (`PaymentID`, `PaymentDate`, `Amount`, `MemberID`)
VALUES
(1, '2024-07-01 10:00:00', 100.00, 1),
(2, '2024-07-02 11:00:00', 50.00, 2),
(3, '2024-07-03 12:00:00', 150.00, 3),
(4, '2024-07-04 13:00:00', 200.00, 4),
(5, '2024-07-05 14:00:00', 75.00, 5),
(6, '2024-07-06 15:00:00', 125.00, 6),
(7, '2024-07-07 16:00:00', 175.00, 7),
(8, '2024-07-08 17:00:00', 90.00, 8),
(9, '2024-07-09 18:00:00', 110.00, 9),
(10, '2024-07-10 19:00:00', 140.00, 10);

INSERT INTO `Package` (`PackageID`, `PackageName`, `BrandIndicator`, `NumberOfClasses`, `Price`)
VALUES
(1, 'Yoga Package', 'BrandA', 10, 150.00),
(2, 'Weight Training Package', 'BrandB', 20, 250.00),
(3, 'Pilates Package', 'BrandA', 15, 200.00),
(4, 'Zumba Package', 'BrandB', 12, 180.00),
(5, 'CrossFit Package', 'BrandA', 25, 300.00),
(6, 'Spin Package', 'BrandB', 18, 220.00),
(7, 'Aerobics Package', 'BrandA', 10, 150.00),
(8, 'Kickboxing Package', 'BrandB', 20, 250.00),
(9, 'Strength Training Package', 'BrandA', 15, 200.00),
(10, 'Dance Package', 'BrandB', 10, 150.00);

INSERT INTO `PersonalTraining` (`SessionID`, `MemberID`, `InstructorID`, `SessionDate`, `PointsEarned`)
VALUES
(1, 1, 1, '2024-07-01 10:00:00', 10),
(2, 2, 2, '2024-07-02 10:00:00', 20),
(3, 3, 3, '2024-07-03 10:00:00', 15),
(4, 4, 4, '2024-07-04 10:00:00', 25),
(5, 5, 5, '2024-07-05 10:00:00', 30),
(6, 6, 6, '2024-07-06 10:00:00', 35),
(7, 7, 7, '2024-07-07 10:00:00', 40),
(8, 8, 8, '2024-07-08 10:00:00', 45),
(9, 9, 9, '2024-07-09 10:00:00', 50),
(10, 10, 10, '2024-07-10 10:00:00', 55);

INSERT INTO `Merchandise` (`MerchandiseID`, `Name`, `Price`, `Inventory`)
VALUES
(1, 'Yoga Mat', 20.00, 100),
(2, 'Dumbbell Set', 50.00, 50),
(3, 'Resistance Bands', 15.00, 150),
(4, 'Kettlebells', 40.00, 80),
(5, 'Jump Rope', 10.00, 200),
(6, 'Medicine Ball', 25.00, 70),
(7, 'Stationary Bike', 300.00, 20),
(8, 'Treadmill', 500.00, 15),
(9, 'Rowing Machine', 400.00, 10),
(10, 'Elliptical', 450.00, 5);

INSERT INTO `PointActivity` (`PointActivityID`, `MemberID`, `Points`, `ActivityDate`, `ActivityType`)
VALUES
(1, 1, 10, '2024-07-01 09:00:00', 'Attendance'),
(2, 2, 20, '2024-07-02 09:00:00', 'Attendance'),
(3, 3, 15, '2024-07-03 09:00:00', 'Attendance'),
(4, 4, 25, '2024-07-04 09:00:00', 'Attendance'),
(5, 5, 30, '2024-07-05 09:00:00', 'Attendance'),
(6, 6, 35, '2024-07-06 09:00:00', 'Attendance'),
(7, 7, 40, '2024-07-07 09:00:00', 'Attendance'),
(8, 8, 45, '2024-07-08 09:00:00', 'Attendance'),
(9, 9, 50, '2024-07-09 09:00:00', 'Attendance'),
(10, 10, 55, '2024-07-10 09:00:00', 'Attendance');

INSERT INTO `Friend` (`FriendID`, `ReferrerMemberID`, `MembershipType`, `PointsEarned`)
VALUES
(1, 1, 'Gold', 10),
(2, 2, 'Silver', 20),
(3, 3, 'Gold', 30),
(4, 4, 'Silver', 40),
(5, 5, 'Gold', 50),
(6, 6, 'Silver', 60),
(7, 7, 'Gold', 70),
(8, 8, 'Silver', 80),
(9, 9, 'Gold', 90),
(10, 10, 'Silver', 100);


-- Create Member Table
CREATE TABLE Member (
    MemberID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(255) NOT NULL,
    Address VARCHAR(255) NOT NULL,
    Email VARCHAR(255) NOT NULL,
    Phone VARCHAR(20),
    EmergencyContact VARCHAR(255),
    MembershipType VARCHAR(50),
    BrandAffiliation VARCHAR(50),
    Points INT DEFAULT 0,
    ReferralID INT,
    FOREIGN KEY (ReferralID) REFERENCES Member(MemberID)
);

-- Create Instructor Table
CREATE TABLE Instructor (
    InstructorID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(255) NOT NULL,
    Certification VARCHAR(255),
    Specialization VARCHAR(255),
    Schedule VARCHAR(255),
    Revenue FLOAT DEFAULT 0.0
);

-- Create Equipment Table
CREATE TABLE Equipment (
    EquipmentID INT PRIMARY KEY AUTO_INCREMENT,
    EquipmentName VARCHAR(255) NOT NULL,
    RentalRate FLOAT,
    RentalType VARCHAR(50),
    Status VARCHAR(50)
);

-- Create Class Table
CREATE TABLE Class (
    ClassID INT PRIMARY KEY AUTO_INCREMENT,
    ClassName VARCHAR(255) NOT NULL,
    BrandIndicator VARCHAR(50),
    IntensityLevel VARCHAR(50),
    InstructorID INT,
    FOREIGN KEY (InstructorID) REFERENCES Instructor(InstructorID)
);

-- Create ContactNumber Table
CREATE TABLE ContactNumber (
    ContactNumberID INT PRIMARY KEY AUTO_INCREMENT,
    MemberID INT,
    ContactNumber VARCHAR(20),
    FOREIGN KEY (MemberID) REFERENCES Member(MemberID)
);

-- Create Friend Table
CREATE TABLE Friend (
    FriendID INT PRIMARY KEY AUTO_INCREMENT,
    ReferrerMemberID INT,
    MembershipType VARCHAR(50),
    PointsEarned INT,
    FOREIGN KEY (ReferrerMemberID) REFERENCES Member(MemberID)
);

-- Create Rental Table
CREATE TABLE Rental (
    RentalID INT PRIMARY KEY AUTO_INCREMENT,
    RentalDate DATETIME NOT NULL,
    ReturnDate DATETIME,
    MemberID INT,
    EquipmentID INT,
    FOREIGN KEY (MemberID) REFERENCES Member(MemberID),
    FOREIGN KEY (EquipmentID) REFERENCES Equipment(EquipmentID)
);

-- Create Attendance Table
CREATE TABLE Attendance (
    AttendanceID INT PRIMARY KEY AUTO_INCREMENT,
    ClassID INT,
    MemberID INT,
    AttendanceDate DATETIME NOT NULL,
    FOREIGN KEY (ClassID) REFERENCES Class(ClassID),
    FOREIGN KEY (MemberID) REFERENCES Member(MemberID)
);

-- Create Payment Table
CREATE TABLE Payment (
    PaymentID INT PRIMARY KEY AUTO_INCREMENT,
    PaymentDate DATETIME NOT NULL,
    Amount FLOAT,
    MemberID INT,
    FOREIGN KEY (MemberID) REFERENCES Member(MemberID)
);

-- Create Package Table
CREATE TABLE Package (
    PackageID INT PRIMARY KEY AUTO_INCREMENT,
    PackageName VARCHAR(255) NOT NULL,
    BrandIndicator VARCHAR(50),
    NumberOfClasses INT,
    Price FLOAT
);

-- Create PersonalTraining Table
CREATE TABLE PersonalTraining (
    SessionID INT PRIMARY KEY AUTO_INCREMENT,
    MemberID INT,
    InstructorID INT,
    SessionDate DATETIME NOT NULL,
    PointsEarned INT,
    FOREIGN KEY (MemberID) REFERENCES Member(MemberID),
    FOREIGN KEY (InstructorID) REFERENCES Instructor(InstructorID)
);

-- Create Merchandise Table
CREATE TABLE Merchandise (
    MerchandiseID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(255) NOT NULL,
    Price FLOAT,
    Inventory INT
);

-- Create PointActivity Table
CREATE TABLE PointActivity (
    PointActivityID INT PRIMARY KEY AUTO_INCREMENT,
    MemberID INT,
    Points INT,
    ActivityDate DATETIME NOT NULL,
    ActivityType VARCHAR(255),
    FOREIGN KEY (MemberID) REFERENCES Member(MemberID)
);

-- Create VIPMember Table
CREATE TABLE VIPMember (
    VIPMemberID INT PRIMARY KEY AUTO_INCREMENT,
    MemberID INT,
    ExclusiveBenefits VARCHAR(255),
    FOREIGN KEY (MemberID) REFERENCES Member(MemberID)
);

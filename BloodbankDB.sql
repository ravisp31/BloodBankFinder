CREATE DATABASE BloodBankDB;
GO
USE BloodBankDB;
GO


CREATE TABLE Donors (
    DonorID INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    BloodGroup NVARCHAR(10) NOT NULL, -- A+, A-, B+, B-, O+, O-, AB+, AB-
    City NVARCHAR(50) NOT NULL,
    Phone NVARCHAR(15) NOT NULL,
    Email NVARCHAR(100) UNIQUE NOT NULL,
    Password NVARCHAR(50) NOT NULL,
    IsAvailable NVARCHAR(20) DEFAULT 'Available' 
);


CREATE TABLE EmergencyRequests (
    RequestID INT IDENTITY(1,1) PRIMARY KEY,
    PatientName NVARCHAR(100) NOT NULL,
    BloodGroup NVARCHAR(10) NOT NULL,
    HospitalName NVARCHAR(150) NOT NULL,
    City NVARCHAR(50) NOT NULL,
    ContactPhone NVARCHAR(15) NOT NULL,
    RequestDate DATETIME DEFAULT GETDATE()
);


INSERT INTO Donors (FullName, BloodGroup, City, Phone, Email, Password, IsAvailable)
VALUES 
('Ravi SP', 'B+', 'Chennai', '6380404842', 'ravi@gmail.com', '1234', 'Available'),
('Santhosh P', 'AB+', 'Chennai', '9123456780', 'Santhosh@gmail.com', '1234', 'Available'),
('Vinoth G', 'o+', 'Chennai', '9245874787', 'Vinoth@gmail.com', '1234', 'Available');
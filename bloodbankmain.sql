USE BloodBankDB;
GO


CREATE PROCEDURE sp_SearchDonors
    @BloodGroup NVARCHAR(10),
    @City NVARCHAR(50)
AS
BEGIN
    SELECT FullName, BloodGroup, City, Phone, IsAvailable 
    FROM Donors 
    WHERE BloodGroup = @BloodGroup 
      AND City = @City 
      AND IsAvailable = 'Available';
END
GO


CREATE PROCEDURE sp_GetAllAvailableDonors
AS
BEGIN
    SELECT FullName, BloodGroup, City, Phone, IsAvailable 
    FROM Donors 
    WHERE IsAvailable = 'Available';
END
GO


CREATE PROCEDURE sp_InsertEmergencyRequest
    @PatientName NVARCHAR(100),
    @BloodGroup NVARCHAR(10),
    @HospitalName NVARCHAR(150),
    @City NVARCHAR(50),
    @ContactPhone NVARCHAR(15)
AS
BEGIN
    INSERT INTO EmergencyRequests (PatientName, BloodGroup, HospitalName, City, ContactPhone)
    VALUES (@PatientName, @BloodGroup, @HospitalName, @City, @ContactPhone);
END
GO


CREATE PROCEDURE sp_GetAllEmergencyRequests
AS
BEGIN
    SELECT RequestID, PatientName, BloodGroup, HospitalName, City, ContactPhone, RequestDate 
    FROM EmergencyRequests 
    ORDER BY RequestID DESC;
END
GO


CREATE PROCEDURE sp_DeleteEmergencyRequest
    @RequestID INT
AS
BEGIN
    DELETE FROM EmergencyRequests WHERE RequestID = @RequestID;
END
GO

CREATE PROCEDURE sp_ResetPassword
    @Email NVARCHAR(100),
    @Phone NVARCHAR(15),
    @NewPassword NVARCHAR(50)
AS
BEGIN
    UPDATE Donors 
    SET Password = @NewPassword 
    WHERE Email = @Email AND Phone = @Phone;
END
GO

EXEC sp_GetAllEmergencyRequests;
EXEC sp_GetAllAvailableDonors;
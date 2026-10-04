--CREATE TABLE Users
--(
--    UserID INT IDENTITY(1,1) PRIMARY KEY,
--
--    FullName NVARCHAR(100) NOT NULL,
--
--    EnrollmentNo NVARCHAR(30) NOT NULL UNIQUE,
--
--    Email NVARCHAR(100) NOT NULL UNIQUE,
--
--    Phone NVARCHAR(15) NOT NULL,
--
--    CollegeName NVARCHAR(150) NOT NULL,
--
--    PasswordHash NVARCHAR(256) NOT NULL,
--
--    UserRole NVARCHAR(30) NOT NULL
--        DEFAULT 'Student',
--
--    IsActive BIT NOT NULL
--        DEFAULT 1,
--
--    CreatedAt DATETIME NOT NULL
--        DEFAULT GETDATE(),
--
--    CONSTRAINT CK_Users_UserRole
--        CHECK (UserRole IN ('Admin', 'Student', 'Coordinator'))
--);

--SELECT
--    COLUMN_NAME,
--    DATA_TYPE,
--    CHARACTER_MAXIMUM_LENGTH,
--    IS_NULLABLE
--FROM INFORMATION_SCHEMA.COLUMNS
--WHERE TABLE_NAME = 'Users'
--ORDER BY ORDINAL_POSITION;

--ALTER TABLE dbo.Users
--ADD
--    Branch NVARCHAR(100) NULL,
--    CurrentYear NVARCHAR(20) NULL;

--SELECT
--    COLUMN_NAME,
--    DATA_TYPE,
--    CHARACTER_MAXIMUM_LENGTH,
--    IS_NULLABLE
--FROM INFORMATION_SCHEMA.COLUMNS
--WHERE TABLE_NAME = 'Users'
--ORDER BY ORDINAL_POSITION;

--USE TechnoPlanetDB;
--Go
--
--SELECT DISTINCT
--    R.RegistrationID,
--    R.EventID,
--    R.TeamName,
--    R.RegistrationStatus,
--    E.EventName,
--    E.EventDate,
--    E.Venue
--ORDER BY R.RegistrationDate DESC

UPDATE Users
SET UserRole = 'Admin',
    IsActive = 1
WHERE Email = 'admin@gmail.com';
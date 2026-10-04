--SELECT
--    RegistrationID,
--    EventID,
--    TeamName,
--    RegistrationDate
--FROM Registrations
--WHERE EventID = 7
--ORDER BY RegistrationID;

--CREATE TABLE Announcements (
--    AnnouncementID INT IDENTITY(1,1) PRIMARY KEY,
--
--    Title NVARCHAR(150) NOT NULL,
--
--    Description NVARCHAR(MAX) NOT NULL,
--
--    CreatedAt DATETIME NOT NULL
--        DEFAULT GETDATE(),
--
--    UpdatedAt DATETIME NULL,
--
--    IsPublished BIT NOT NULL
--        DEFAULT 0
--);

--INSERT INTO Announcements (Title, Description, IsPublished)
--VALUES
--(
--    'TechnoPlanet Registration Open',
--    'Registrations are now open for TechnoPlanet events.',
--    1
--),
--(
--    'Event Schedule Update',
--    'The updated event schedule will be announced soon.',
--    0
--);


--CREATE TABLE Sponsors (
--    SponsorID INT IDENTITY(1,1) PRIMARY KEY,
--    SponsorName NVARCHAR(150) NOT NULL,
--    SponsorType NVARCHAR(50) NOT NULL,
--    LogoPath NVARCHAR(250) NULL,
--    WebsiteURL NVARCHAR(250) NULL,
--    Description NVARCHAR(500) NULL,
--    IsActive BIT NOT NULL DEFAULT 1,
--    CreatedAt DATETIME NOT NULL DEFAULT GETDATE()
--);

--CREATE TABLE PortalSettings (
--    SettingID INT PRIMARY KEY IDENTITY(1,1),
--
--    AdminName NVARCHAR(100) NOT NULL,
--    AdminEmail NVARCHAR(100) NOT NULL,
--
--    PortalName NVARCHAR(100) NOT NULL,
--    Edition NVARCHAR(30) NOT NULL,
--    ContactEmail NVARCHAR(100) NOT NULL,
--
--    RegistrationEnabled BIT NOT NULL DEFAULT 1,
--
--    UpdatedAt DATETIME NOT NULL DEFAULT GETDATE()
--);

--INSERT INTO PortalSettings
--(
--    AdminName,
--    AdminEmail,
--    PortalName,
--    Edition,
--    ContactEmail,
--    RegistrationEnabled
--)
--VALUES
--(
--    'Admin',
--    'admin@technoplanet.com',
--    'TechnoPlanet',
--    '2026',
--    'contact@technoplanet.com',
--    1
--);

SELECT
    RS.ResultID,
    RS.RegistrationID,
    R.EventID,
    E.EventName,
    RS.Position,
    RS.AwardTitle,
    RS.IsPublished
FROM Results RS
JOIN Registrations R
    ON RS.RegistrationID = R.RegistrationID
JOIN Events E
    ON R.EventID = E.EventID
ORDER BY E.EventName, RS.Position;
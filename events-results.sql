--USE TechnoPlanetDB;
--GO
--
--CREATE TABLE Results
--(
--    ResultID INT IDENTITY(1,1) PRIMARY KEY,
--
--    RegistrationID INT NOT NULL,
--
--    Position INT NOT NULL,
--
--    AwardTitle NVARCHAR(50),
--
--    Remarks NVARCHAR(250),
--
--    PublishedAt DATETIME DEFAULT GETDATE(),
--
--    IsPublished BIT DEFAULT 0,
--
--    CONSTRAINT FK_Results_Registrations
--        FOREIGN KEY (RegistrationID)
--        REFERENCES Registrations(RegistrationID),
--
--    CONSTRAINT UQ_Results_Registration
--        UNIQUE (RegistrationID),
--
--    CONSTRAINT CK_Results_Position
--        CHECK (Position > 0)
--);
--GO

USE TechnoPlanetDB;
GO

ALTER TABLE Results
ADD
    Score DECIMAL(10,2) NULL,
    PrizeAmount DECIMAL(10,2) NULL;
GO
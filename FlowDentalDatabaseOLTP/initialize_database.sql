
-- drop existing tables
DROP TABLE IF EXISTS dbo.[Patients];

-- create Patient table
CREATE TABLE dbo.[Patients] (
    PatientID       INT IDENTITY PRIMARY KEY,
    FirstName       NVARCHAR(50) NOT NULL,
    MiddleInitial   NVARCHAR(10),
    LastName        NVARCHAR(50) NOT NULL,
    DateOfBirth     DATE NOT NULL,
    Gender          CHAR(1) NOT NULL,
    Phone           NVARCHAR(20),
    City            NVARCHAR(100) NOT NULL,
    Country         NVARCHAR(50) NOT NULL,

    CreatedAt       DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),
    CreatedBy       NVARCHAR(50) NOT NULL DEFAULT SUSER_SNAME(),
    ModifiedAt      DATETIME2 NULL,
    ModifiedBy      NVARCHAR(50) NULL
);

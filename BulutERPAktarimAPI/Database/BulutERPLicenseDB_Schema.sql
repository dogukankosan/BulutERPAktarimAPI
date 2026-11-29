-- BulutERPAktarimAPI license database schema (SQL Server)
-- Usage: run once on the target SQL Server instance.

IF DB_ID(N'BulutERPLicenseDB') IS NULL
    CREATE DATABASE BulutERPLicenseDB;
GO

USE BulutERPLicenseDB;
GO

IF OBJECT_ID(N'dbo.Licenses', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Licenses
    (
        Id         INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Licenses PRIMARY KEY,
        Hwid       NVARCHAR(200)     NOT NULL,
        ExpiryDate DATETIME2(0)      NOT NULL,          -- UTC
        IsActive   BIT               NOT NULL CONSTRAINT DF_Licenses_IsActive  DEFAULT (1),
        Note       NVARCHAR(500)     NULL,              -- customer / company info
        CreatedAt  DATETIME2(0)      NOT NULL CONSTRAINT DF_Licenses_CreatedAt DEFAULT (SYSUTCDATETIME()),
        UpdatedAt  DATETIME2(0)      NOT NULL CONSTRAINT DF_Licenses_UpdatedAt DEFAULT (SYSUTCDATETIME()),
        CONSTRAINT UQ_Licenses_Hwid UNIQUE (Hwid)       -- one license per device, also indexes lookups
    );
END
GO

-- Optional: least-privilege login for the API (do not use sa).
-- Replace the password before running.
/*
USE master;
CREATE LOGIN BulutERPLicenseApi WITH PASSWORD = N'CHANGE_ME_Strong_Password!', CHECK_POLICY = ON;
GO
USE BulutERPLicenseDB;
CREATE USER BulutERPLicenseApi FOR LOGIN BulutERPLicenseApi;
GRANT SELECT, INSERT, UPDATE ON dbo.Licenses TO BulutERPLicenseApi;
GO
*/

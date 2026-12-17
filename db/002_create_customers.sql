USE AgentPolicy;
GO

IF OBJECT_ID('dbo.Customers') IS NULL
CREATE TABLE dbo.Customers (
    Id          INT IDENTITY(1,1)   NOT NULL CONSTRAINT PK_Customers PRIMARY KEY,
    FullName    NVARCHAR(200)       NOT NULL,
    NationalId  CHAR(13)            NOT NULL CONSTRAINT UQ_Customers_NationalId UNIQUE,
    DateOfBirth DATE                NOT NULL,
    Email       NVARCHAR(256)       NULL,
    CreatedAt    DATETIME2(0)        NOT NULL CONSTRAINT DF_Customers_CreatedAt DEFAULT SYSUTCDATETIME()
);
GO
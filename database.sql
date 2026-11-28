-- =============================================================
-- TRUONG DAI HOC SU PHAM KY THUAT TP.HCM (HCMUTE)
-- MON HOC: LAP TRINH WEB - BAI TAP 5 (SPRING BOOT 4 + JSP/JSTL)
-- CO SO DU LIEU: webst2 (SQL Server)
-- =============================================================

USE master;
GO

IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = N'webst2')
BEGIN
    CREATE DATABASE [webst2];
END
GO

USE [webst2];
GO

IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='User' AND xtype='U')
BEGIN
    CREATE TABLE [User] (
        [id] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        [email] VARCHAR(255) NULL,
        [username] VARCHAR(255) NOT NULL UNIQUE,
        [fullname] NVARCHAR(255) NULL,
        [password] VARCHAR(255) NOT NULL,
        [avatar] VARCHAR(500) NULL,
        [roleid] INT NOT NULL DEFAULT 5, -- 1: Admin, 2: Manager, 5: User
        [phone] VARCHAR(50) NULL,
        [status] INT NOT NULL DEFAULT 1, -- 1: Hoat dong, 0: Khoa
        [code] VARCHAR(50) NULL,
        [createddate] DATE NULL
    );
END
GO

IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='categories' AND xtype='U')
BEGIN
    CREATE TABLE categories (
        [CategoryId] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        [CategoryName] NVARCHAR(150) NOT NULL,
        [Images] NVARCHAR(500) NULL,
        [Status] INT NOT NULL DEFAULT 1
    );
END
GO


-- 1. Basic System & String Checks

SELECT SYSTEM_USER AS LoginUser;
SELECT 'HelloWorld!!!' AS Greeting;
SELECT N'तन्मय' AS UnicodeName, 'तन्मय' AS NonUnicodeName;

SELECT @@VERSION AS SqlServerVersion, 
       DB_NAME() AS CurrentDb,
       SYSTEM_USER AS LoginName;
GO


-- 2. Database Setup & Cleanup

IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = N'ToDoAppDB')
BEGIN
    CREATE DATABASE ToDoAppDB;
END
GO

-- Clean up accidental Users table in master if present
USE master;
GO
DROP TABLE IF EXISTS dbo.Users;
GO


-- 3. Switch to ToDoAppDB & Reset Tables Safely

USE ToDoAppDB;
GO

-- Drop in child-to-parent order to avoid foreign key errors
DROP TABLE IF EXISTS dbo.Tasks;
DROP TABLE IF EXISTS dbo.Categories;
DROP TABLE IF EXISTS dbo.Users;
GO


-- 4. Create Tables

CREATE TABLE dbo.Users (
    UserId INT IDENTITY(1,1) NOT NULL,
    FullName NVARCHAR(150) NOT NULL,
    Email NVARCHAR(254) NOT NULL,
    CreatedDate DATETIME2 NOT NULL
        CONSTRAINT DF_Users_CreatedDate DEFAULT GETDATE(),
    CONSTRAINT PK_Users PRIMARY KEY (UserId),
    CONSTRAINT UQ_Users_Email UNIQUE (Email)
);
GO

CREATE TABLE dbo.Categories (
    CategoryId INT IDENTITY(1,1) NOT NULL,
    UserId INT NOT NULL,
    CategoryName NVARCHAR(100) NOT NULL,
    CreatedDate DATETIME2 NOT NULL
        CONSTRAINT DF_Categories_CreatedDate DEFAULT GETDATE(),
    CONSTRAINT PK_Categories PRIMARY KEY (CategoryId),
    CONSTRAINT FK_Categories_Users FOREIGN KEY (UserId) REFERENCES dbo.Users(UserId)
);
GO

CREATE TABLE dbo.Tasks (
    TaskId INT IDENTITY(1,1) NOT NULL,
    Title NVARCHAR(150) NOT NULL,
    UserId INT NOT NULL,
    CategoryId INT NULL,
    Status NVARCHAR(20) NOT NULL
        CONSTRAINT DF_Tasks_Status DEFAULT N'Pending',
    DueDate DATE NULL,
    CreatedAt DATETIME2 NOT NULL
        CONSTRAINT DF_Tasks_CreatedAt DEFAULT GETDATE(),
    CONSTRAINT PK_Tasks PRIMARY KEY (TaskId),
    CONSTRAINT FK_Tasks_Users FOREIGN KEY (UserId) REFERENCES dbo.Users(UserId),
    CONSTRAINT FK_Tasks_Categories FOREIGN KEY (CategoryId) REFERENCES dbo.Categories(CategoryId),
    CONSTRAINT CK_Tasks_Status CHECK (Status IN (N'Pending', N'In Progress', N'Completed'))
);
GO


-- 5. Insert Sample Data

-- Insert Sample Users (UserId 1, 2, 3)
INSERT INTO dbo.Users (FullName, Email)
VALUES 
    (N'Tanmay', N'tanmay@example.com'),
    (N'Aarav Sharma', N'aarav@example.com'),
    (N'Priya Patel', N'priya@example.com');
GO

-- Insert Sample Categories (CategoryId 1, 2, 3, 4)
INSERT INTO dbo.Categories (UserId, CategoryName)
VALUES 
    (1, N'Work'),
    (1, N'Health & Fitness'),
    (2, N'Study & Learning'),
    (3, N'Shopping');
GO

-- Insert 12 Sample Tasks
INSERT INTO dbo.Tasks (Title, UserId, CategoryId, Status, DueDate)
VALUES 
    (N'Finish SQL Server setup', 1, 1, N'Completed', '2026-12-12'),
    (N'Prepare weekly project report', 1, 1, N'In Progress', '2026-12-14'),
    (N'Send client follow-up emails', 1, 1, N'Pending', '2026-12-16'),
    (N'Morning 5km run', 1, 2, N'Pending', '2026-12-13'),
    (N'Book annual health checkup', 1, 2, N'Pending', '2026-12-18'),
    (N'Pay monthly electricity bill', 1, NULL, N'Pending', '2026-12-20'),
    (N'Practice T-SQL JOIN queries', 2, 3, N'In Progress', '2026-12-15'),
    (N'Complete database normalization module', 2, 3, N'Pending', '2026-12-19'),
    (N'Review SSMS visual diagram notes', 2, 3, N'Completed', '2026-12-11'),
    (N'Buy groceries for the week', 3, 4, N'Pending', '2026-12-14'),
    (N'Order new desk lamp', 3, 4, N'Completed', '2026-12-10'),
    (N'Pick up dry cleaning', 3, 4, N'In Progress', '2026-12-13');
GO


-- 6. Verify All Three Tables

SELECT * FROM dbo.Users;
SELECT * FROM dbo.Categories;
SELECT * FROM dbo.Tasks;
GO

SELECT Title FROM dbo.Tasks;
SELECT * FROM dbo.Tasks 
WHERE TaskId = 2;

SELECT * FROM dbo.Tasks 
WHERE Status = 'Pending';

UPDATE dbo.Tasks
SET DueDate = '2026-12-31'
WHERE TaskId = 5;
GO
SELECT * FROM dbo.Tasks 
WHERE TaskId = 5;

SELECT * FROM dbo.Tasks 
ORDER BY DueDate ASC

SELECT * FROM dbo.Tasks 
ORDER BY Title DESC

UPDATE dbo.Tasks
SET Status = 'Completed'
WHERE TaskId = 6;
GO
SELECT * FROM dbo.Tasks 
WHERE TaskId = 6;

UPDATE dbo.Tasks
SET Status = 'Completed'
WHERE TaskId = 3;
GO
SELECT * FROM dbo.Tasks 
WHERE TaskId = 3;  

SELECT Status, COUNT(*) AS TotalTasks
FROM dbo.Tasks
GROUP BY Status;

SELECT UserId, COUNT(*) AS TaskCount
FROM dbo.Tasks
GROUP BY UserId;

SELECT 
    u.UserId,
    u.FullName,
    t.TaskId,
    t.Title,
    t.Status,
    t.DueDate
FROM dbo.Users u
INNER JOIN dbo.Tasks t ON u.UserId = t.UserId
ORDER BY u.FullName ASC, t.DueDate ASC;

SELECT 
    c.CategoryId,
    c.CategoryName,
    t.TaskId,
    t.Title,
    t.Status
FROM dbo.Categories c
FULL OUTER JOIN dbo.Tasks t ON c.CategoryId = t.CategoryId
ORDER BY c.CategoryName ASC, t.TaskId ASC;

SELECT 
    c.CategoryId,
    c.CategoryName,
    t.TaskId,
    t.Title,
    t.Status,
    t.DueDate
FROM dbo.Categories c
lEFT JOIN dbo.Tasks t ON c.CategoryId = t.CategoryId
ORDER BY t.TaskId ASC;

SELECT 
    c.CategoryId,
    c.CategoryName,
    t.TaskId,
    t.Title,
    t.Status,
    t.DueDate
FROM dbo.Categories c
RIGHT JOIN dbo.Tasks t ON c.CategoryId = t.CategoryId
ORDER BY t.TaskId ASC;



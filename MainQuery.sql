USE master;
GO

DROP DATABASE IF EXISTS TaskSphere;
GO

CREATE DATABASE TaskSphere;
GO

USE TaskSphere;
GO

CREATE TABLE Users (
UserID INT Identity(1,1) PRIMARY KEY,
Username NVARCHAR(30) NOT NULL,
Password NVARCHAR(100) NOT NULL
);
GO

CREATE TABLE TaskCategory (
CategoryID INT IDENTITY(1,1) PRIMARY KEY,
CategoryName NVARCHAR(50) NOT NULL,
CategoryDescription NVARCHAR(1000)
);
GO

CREATE TABLE Task (
TaskID INT Identity(1,1) PRIMARY KEY,
TaskOwnerID INT NOT NULL,
TaskCategoryID INT,
TaskName NVARCHAR(100) NOT NULL,
Status BIT NOT NULL,
TaskDescription NVARCHAR(2000),
Deadline DATETIME,

CONSTRAINT FK_Task_User
FOREIGN KEY (TaskOwnerID)
REFERENCES Users(UserID),

CONSTRAINT FK_Task_TaskCategory
FOREIGN KEY (TaskCategoryID)
REFERENCES TaskCategory(CategoryID)
);

INSERT INTO TaskCategory (CategoryName, CategoryDescription)
VALUES
('Arbete', 'Uppgifter relaterade till arbete, projekt och yrkesmässig utveckling.'),
('Privat', 'Personliga ärenden och vardagliga aktiviteter.'),
('Studier', 'Uppgifter relaterade till utbildning, kurser och självstudier.');
GO

INSERT INTO Users (Username, Password)
VALUES
('testuser', 'TestPassword123');
GO

INSERT INTO Task (TaskOwnerID, TaskCategoryID ,TaskName, Status, TaskDescription, Deadline)
VALUES
(1, 1, 'Kodning', 0, 'Koda databas och C#', '2027-01-01 17:00:00'),
(1, 2, 'Tandborstning', 1, 'Minst 2 minuter!', '2026-12-08 15:33:18'),
(1, 3, 'Kodning igen', 0, 'Frontend utveckling.', '2029-01-01 17:00:00');
GO


SELECT
TaskName,
TaskCategory.CategoryName,
Status,
TaskDescription,
Deadline
FROM Task
INNER JOIN TaskCategory ON Task.TaskCategoryID = TaskCategory.CategoryID;
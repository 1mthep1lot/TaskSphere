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



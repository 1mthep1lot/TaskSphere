USE master;
GO

--DROP DATABASE IF EXISTS TaskSphere;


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
CategoryID INT IDENTITY(1,1),
CategoryName NVARCHAR(50) NOT NULL,
CategoryDescription NVARCHAR(1000)
);
GO

CREATE TABLE Task (
TaskID INT Identity(1,1) PRIMARY KEY,
TaskOwnerID INT NOT NULL,
TaskCategoryID int,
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



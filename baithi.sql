-- miniproject 
CREATE DATABASE IF NOT EXISTS ONLINE_LEARNING;
USE ONLINE_LEARNING;
CREATE TABLE Student (
    StudentID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100) NOT NULL,
    BirthDate DATE,
    Email VARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE Instructor (
    InstructorID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE Course (
    CourseID INT PRIMARY KEY AUTO_INCREMENT,
    CourseName VARCHAR(100) NOT NULL,
    Description TEXT,
    TotalSessions INT CHECK (TotalSessions > 0),
    InstructorID INT,
    
    CONSTRAINT FK_Course_Instructor
    FOREIGN KEY (InstructorID) REFERENCES Instructor(InstructorID)
);
CREATE TABLE Enrollment (
    EnrollmentID INT PRIMARY KEY AUTO_INCREMENT,
    StudentID INT,
    CourseID INT,
    EnrollDate DATE DEFAULT CURRENT_DATE,
    
    CONSTRAINT FK_Enroll_Student
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    
    CONSTRAINT FK_Enroll_Course
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID),
    
    CONSTRAINT UQ_Student_Course UNIQUE (StudentID, CourseID)
);
CREATE TABLE Result (
    ResultID INT PRIMARY KEY AUTO_INCREMENT,
    StudentID INT,
    CourseID INT,
    MidScore DECIMAL(4,2) CHECK (MidScore BETWEEN 0 AND 10),
    FinalScore DECIMAL(4,2) CHECK (FinalScore BETWEEN 0 AND 10),
    
    CONSTRAINT FK_Result_Student
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    
    CONSTRAINT FK_Result_Course
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID),
    
    CONSTRAINT UQ_Result UNIQUE (StudentID, CourseID)
);
INSERT INTO Student (FullName, BirthDate, Email) VALUES
('Nguyen Van A', '2004-05-10', 'a@gmail.com'),
('Tran Thi B', '2003-08-20', 'b@gmail.com'),
('Le Van C', '2004-01-15', 'c@gmail.com'),
('Pham Thi D', '2002-11-25', 'd@gmail.com'),
('Hoang Van E', '2003-03-05', 'e@gmail.com');
INSERT INTO Instructor (FullName, Email) VALUES
('Thay Minh', 'minh@gmail.com'),
('Co Lan', 'lan@gmail.com'),
('Thay Hung', 'hung@gmail.com'),
('Co Hoa', 'hoa@gmail.com'),
('Thay Nam', 'nam@gmail.com');
INSERT INTO Course (CourseName, Description, TotalSessions, InstructorID) VALUES
('SQL Co Ban', 'Hoc SQL tu dau', 20, 1),
('Lap Trinh Python', 'Python cho nguoi moi', 25, 2),
('Java Core', 'Lap trinh Java', 30, 3),
('Web Development', 'HTML CSS JS', 28, 4),
('Data Science', 'Phan tich du lieu', 35, 5);
INSERT INTO Enrollment (StudentID, CourseID) VALUES
(1,1),
(1,2),
(2,1),
(3,3),
(4,4),
(5,5);
INSERT INTO Result (StudentID, CourseID, MidScore, FinalScore) VALUES
(1,1,8,9),
(1,2,7,8),
(2,1,6,7),
(3,3,9,9.5),
(4,4,5,6),
(5,5,8,8.5);
UPDATE Student
SET Email = 'newemail@gmail.com'
WHERE StudentID = 1;
UPDATE Course
SET Description = 'SQL tu co ban den nang cao'
WHERE CourseID = 1;
UPDATE Result
SET FinalScore = 9.8
WHERE StudentID = 1 AND CourseID = 1;
DELETE FROM Enrollment
WHERE EnrollmentID = 6;
DELETE FROM Result
WHERE StudentID = 5 AND CourseID = 5;
SELECT * FROM Student;
SELECT * FROM Instructor;
SELECT * FROM Course;
SELECT * FROM Enrollment;
SELECT * FROM Result;
CREATE DATABASE StudentScoreManagement;
USE StudentScoreManagement;

-- 1. STUDENT
CREATE TABLE Student (
    StudentId VARCHAR(10) PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    DateOfBirth DATE,
    Gender ENUM('Nam', 'Nu') DEFAULT 'Nam',
    Email VARCHAR(100) UNIQUE
);

-- 2. SUBJECT
CREATE TABLE Subject (
    SubjectId VARCHAR(10) PRIMARY KEY,
    SubjectName VARCHAR(100) NOT NULL,
    Credit INT NOT NULL
);

-- 3. RESULT
CREATE TABLE Result (
    StudentId VARCHAR(10),
    SubjectId VARCHAR(10),
    Score DECIMAL(4,2),
    PRIMARY KEY (StudentId, SubjectId),
    FOREIGN KEY (StudentId) REFERENCES Student(StudentId),
    FOREIGN KEY (SubjectId) REFERENCES Subject(SubjectId)
);

INSERT INTO Student VALUES
('SV001', 'Nguyen Van A', '2000-01-15', 'Nam', 'a.nguyen@email.com'),
('SV002', 'Tran Thi B', '2001-05-20', 'Nu', 'b.tran@email.com'),
('SV003', 'Le Van C', '1999-11-02', 'Nam', 'c.le@email.com'),
('SV004', 'Pham Thi D', '2002-03-10', 'Nu', 'd.pham@email.com'),
('SV005', 'Hoang Van E', '2000-08-25', 'Nam', 'e.hoang@email.com');

INSERT INTO Subject VALUES
('MH01', 'Co So Du Lieu', 3),
('MH02', 'Lap Trinh Java', 4),
('MH03', 'Lap Trinh Web', 3);

INSERT INTO Result VALUES
('SV001', 'MH01', 8.5),
('SV001', 'MH02', 7.0),
('SV002', 'MH01', 9.0),
('SV002', 'MH02', 6.5),
('SV003', 'MH01', 5.5),
('SV003', 'MH03', 8.0),
('SV004', 'MH02', 4.0);

-- CẬP NHẬT DỮ LIỆU --

-- 1.
UPDATE Subject
SET SubjectName = 'Co So Du Lieu Nang Cao'
WHERE SubjectId = 'MH01';

-- 2.
UPDATE Result
SET Score = 5.5
WHERE StudentId = 'SV004' AND SubjectId = 'MH02';

-- 3.
DELETE FROM Result
WHERE StudentId = 'SV001' AND SubjectId = 'MH02';

-- TRUY VẤN DỮ LIỆU --

-- 1.
SELECT StudentId, FullName, DateOfBirth, Gender, Email
FROM Student
WHERE Gender = 'Nu';

-- 2.
SELECT SubjectId, SubjectName, Credit
FROM Subject
WHERE Credit >= 4;

-- 3.
SELECT StudentId, SubjectId, Score
FROM Result
WHERE SubjectId = 'MH01'
ORDER BY Score DESC;

-- 4.
SELECT *
FROM Student
WHERE FullName LIKE 'Nguyen%';

-- 5.
SELECT StudentId, SubjectId, Score
FROM Result
WHERE Score BETWEEN 8.0 AND 10.0;

-- 6.
SELECT *
FROM Student
ORDER BY DateOfBirth ASC
LIMIT 3;

-- 7.
SELECT Gender, COUNT(*) AS Amount
FROM Student
GROUP BY Gender;


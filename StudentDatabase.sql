
CREATE DATABASE StudentDB;
USE StudentDB;


CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(50),
    year_of_study INT
);


INSERT INTO Students VALUES
(101, 'Yogi', 'CSE', 2),
(102, 'Srini', 'ECE', 3),
(103, 'revi', 'MECH', 1);


SELECT * FROM Students;


SELECT * FROM Students WHERE student_id = 102;


UPDATE Students 
SET year_of_study = 4 
WHERE student_id = 102;


DELETE FROM Students WHERE student_id = 103;


CREATE TABLE Marks (
    student_id INT,
    subject VARCHAR(50),
    mark INT
);

INSERT INTO Marks VALUES
(101, 'Maths', 88),
(102, 'Signals', 92),
(101, 'DBMS', 95);

SELECT Students.name, Marks.subject, Marks.mark
FROM Students
JOIN Marks ON Students.student_id = Marks.student_id;



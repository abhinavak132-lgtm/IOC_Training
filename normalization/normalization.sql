
-- NORMALIZATION

DROP DATABASE IF EXISTS normalization_3nf_bcnf;
CREATE DATABASE normalization_3nf_bcnf;
USE normalization_3nf_bcnf;

-- 

CREATE TABLE Student (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(60) NOT NULL
);

CREATE TABLE Instructor (
    Instructor VARCHAR(60) PRIMARY KEY,
    InstructorOffice VARCHAR(30) NOT NULL
);

CREATE TABLE Course (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(80) NOT NULL,
    Instructor VARCHAR(60) NOT NULL,
    CONSTRAINT fk_course_instructor
        FOREIGN KEY (Instructor) REFERENCES Instructor(Instructor)
);

CREATE TABLE Enrollment (
    StudentID INT NOT NULL,
    CourseID INT NOT NULL,
    PRIMARY KEY (StudentID, CourseID),
    CONSTRAINT fk_enrollment_student
        FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    CONSTRAINT fk_enrollment_course
        FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);

-- Sample data for 3NF
INSERT INTO Student VALUES
(1, 'Arun'),
(2, 'Meena'),
(3, 'Kavin');

INSERT INTO Instructor VALUES
('Dr. Kumar', 'Block A - 201'),
('Ms. Priya', 'Block B - 105');

INSERT INTO Course VALUES
(101, 'Database Management Systems', 'Dr. Kumar'),
(102, 'Python Programming', 'Ms. Priya');

INSERT INTO Enrollment VALUES
(1, 101),
(1, 102),
(2, 101),
(3, 102);

-- Display normalized 3NF tables
SELECT * FROM Student;
SELECT * FROM Instructor;
SELECT * FROM Course;
SELECT * FROM Enrollment;

-- Join the decomposed tables to view student course details
SELECT
    s.StudentID,
    s.StudentName,
    c.CourseID,
    c.CourseName,
    i.Instructor,
    i.InstructorOffice
FROM Enrollment e
JOIN Student s ON e.StudentID = s.StudentID
JOIN Course c ON e.CourseID = c.CourseID
JOIN Instructor i ON c.Instructor = i.Instructor
ORDER BY s.StudentID, c.CourseID;


-- 

CREATE TABLE InstructorCourse (
    Instructor VARCHAR(60) PRIMARY KEY,
    Course VARCHAR(80) NOT NULL
);

CREATE TABLE StudentInstructor (
    Student VARCHAR(60) NOT NULL,
    Instructor VARCHAR(60) NOT NULL,
    PRIMARY KEY (Student, Instructor),
    CONSTRAINT fk_si_instructor
        FOREIGN KEY (Instructor) REFERENCES InstructorCourse(Instructor)
);

-- Sample data for BCNF
INSERT INTO InstructorCourse VALUES
('Dr. Ravi', 'Database Systems'),
('Ms. Nila', 'Operating Systems'),
('Mr. John', 'Computer Networks');

INSERT INTO StudentInstructor VALUES
('Anu', 'Dr. Ravi'),
('Bala', 'Dr. Ravi'),
('Anu', 'Ms. Nila'),
('Charan', 'Mr. John');

-- Display normalized BCNF tables
SELECT * FROM InstructorCourse;
SELECT * FROM StudentInstructor;

-- Reconstruct the original information using JOIN
SELECT
    si.Student,
    ic.Course,
    si.Instructor
FROM StudentInstructor si
JOIN InstructorCourse ic
    ON si.Instructor = ic.Instructor
ORDER BY si.Student, ic.Course;


-- END 


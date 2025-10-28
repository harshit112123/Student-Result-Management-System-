# Student Result Management System Database Setup
# Database Schema for NetBeans Project

# Create database
CREATE DATABASE IF NOT EXISTS project1;
USE project1;

# Create student table
CREATE TABLE student (
    course VARCHAR(20) NOT NULL,
    branch VARCHAR(50) NOT NULL,
    rollnumber VARCHAR(10) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    fathername VARCHAR(100) NOT NULL,
    gender VARCHAR(10) NOT NULL
);

# Create result table  
CREATE TABLE result (
    rollnumber VARCHAR(10) PRIMARY KEY,
    s1 INT(3) NOT NULL,    -- Physics marks
    s2 INT(3) NOT NULL,    -- Chemistry marks
    s3 INT(3) NOT NULL,    -- Mathematics marks
    s4 INT(3) NOT NULL,    -- Computer Science marks
    s5 INT(3) NOT NULL,    -- English marks
    s6 INT(3) NOT NULL,    -- Engineering Physics Lab marks
    s7 INT(3) NOT NULL,    -- Chemistry Lab marks
    FOREIGN KEY (rollnumber) REFERENCES student(rollnumber)
);

# Sample data for testing
INSERT INTO student (course, branch, rollnumber, name, fathername, gender) VALUES
('BCA', 'Computer Science', '10101', 'Amit Kumar', 'Suresh Kumar', 'Male'),
('BCA', 'Computer Science', '10102', 'Anil Kumar', 'Ramesh Kumar', 'Male'),
('BTech', 'Civil Engineering', '20101', 'Priya Sharma', 'Rajesh Sharma', 'Female');

INSERT INTO result (rollnumber, s1, s2, s3, s4, s5, s6, s7) VALUES
('10101', 50, 15, 30, 48, 70, 25, 20),
('10102', 60, 30, 40, 70, 75, 28, 22),
('20101', 45, 25, 35, 55, 65, 24, 18);

# Verify the setup
SELECT 'Database setup completed successfully!' as Status;
SELECT * FROM student;
SELECT * FROM result;
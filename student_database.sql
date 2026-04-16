-- Create Students Table
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(50)
);

-- Create Marks Table
CREATE TABLE Marks (
    student_id INT,
    subject VARCHAR(50),
    marks INT
);

-- Insert Data into Students
INSERT INTO Students VALUES
(1, 'Arun', 'IT'),
(2, 'Divya', 'CSE'),
(3, 'Karthik', 'ECE');

-- Insert Data into Marks
INSERT INTO Marks VALUES
(1, 'Maths', 85),
(1, 'Science', 78),
(2, 'Maths', 90),
(2, 'Science', 88),
(3, 'Maths', 75),
(3, 'Science', 80);

-- Average Marks Query
SELECT s.name, AVG(m.marks) AS avg_marks
FROM Students s
JOIN Marks m ON s.student_id = m.student_id
GROUP BY s.name;

-- Top Performer
SELECT s.name, SUM(m.marks) AS total_marks
FROM Students s
JOIN Marks m ON s.student_id = m.student_id
GROUP BY s.name
ORDER BY total_marks DESC;
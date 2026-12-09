SHOW DATABASES;
USE PROJECT1;
SHOW TABLES;
SELECT * FROM LEARNERS;

-- 1.Count of the number of students who joined the course via LinkedIn, YouTube, Community
 SELECT SOURCEOFJOINING,COUNT(*) TOTAL_STUDENTS FROM LEARNERS GROUP BY SOURCEOFJOINING;
 
-- 2.Grouping via sourceofjoining and the location
SELECT SOURCEOFJOINING,LOCATION, COUNT(*) AS TOTAL_EMPLOYEE FROM LEARNERS GROUP BY SOURCEOFJOINING,LOCATION;

-- 3.Corresponding to each course, how many students have enrolled
SELECT SELECTEDCOURSES ,COUNT(*) FROM LEARNERS GROUP BY SELECTEDCOURSES;

-- 4.Corresponding to individual source of joining, give the maximum years of experience any person hold?
SELECT SOURCEOFJOINING, MAX(YEARSOFEXPERIENCE)AS MAX_YEAR_EXPERIENCE FROM LEARNERS GROUP BY SOURCEOFJOINING;

-- 5.Corresponding to individual source of joining, give the minimum years of experience any person hold?
SELECT SOURCEOFJOINING, MIN(YEARSOFEXPERIENCE) AS MIN_YEAR_EXPERIENCE FROM LEARNERS GROUP BY SOURCEOFJOINING;

-- 6.Corresponding to individual source of joining, give the average experience any person hold?
SELECT SOURCEOFJOINING ,AVG(YEARSOFEXPERIENCE) AS  AVGYEAREXPERIENCE FROM LEARNERS GROUP BY SOURCEOFJOINING;

-- 7.Corresponding to individual source of joining, give the summation experience any person hold?
SELECT SOURCEOFJOINING, SUM(YEARSOFEXPERIENCE) AS TOTAL_EXPERIENCE FROM LEARNERS GROUP BY SOURCEOFJOINING; 

-- 8.Count of the number of students WHOSE VALUE IS GREATER THAN 1 who joined the course via LinkedIn, YouTube, Community  
-- Filteration is required on aggregation ,after group by apply having clause
SELECT SOURCEOFJOINING , COUNT(*) AS TOTAL_NUMBER_STUDENTS FROM LEARNERS GROUP BY SOURCEOFJOINING HAVING TOTAL_NUMBER_STUDENTS >1;

-- Insert two more enrollments in the learners table
INSERT INTO Learners(LearnerFirstName,LearnerLastName,LearnerPhoneNo,LearnerEmailID,LearnerEnrollmentDate,SelectedCourses,YearsOfExperience,LearnerCompany,SourceOfJoining,Batch_Start_Date,Location) VALUES ("Sidhish", "Kumar", '9998827776', "sidhish@gmail.com", '2024-01-21', 1, 4, "Amazon", "LinkedIn", '2024-02-29', "Gurugram");
INSERT INTO Learners(LearnerFirstName,LearnerLastName,LearnerPhoneNo,LearnerEmailID,LearnerEnrollmentDate,SelectedCourses,YearsOfExperience,LearnerCompany,SourceOfJoining,Batch_Start_Date,Location) VALUES ("Kaneesha", "Mishra", '9128887776', "kaneesha@gmail.com", '2024-01-21', 1, 5, "Google", "LinkedIn", '2024-02-29', "Bengaluru");
SELECT * FROM LEARNERS ;

-- 9.Display the count of those students who joined via LinkedIn
SELECT SOURCEOFJOINING , COUNT(*) AS TOTAL_NUMBER_STUDENTS FROM LEARNERS GROUP BY SOURCEOFJOINING HAVING SOURCEOFJOINING ="LINKEDIN";

-- 10.Display the course which doesn't include "Excel"
SELECT * FROM course WHERE CourseName  NOT  LIKE "%Excel%";

-- 11.Display the records of those students who have less than 4 years of experience and source of joining is youtube and location is Chennai
-- Mutiple constraints and all of them should be satisfied, then go for AND Operator in SQL
SELECT* FROM LEARNERS  WHERE YEARSOFEXPERIENCE <4 AND SourceOfJoining="Youtube" AND LOCATION='Chennai';

-- 12.Display the records of those students who have years of experience between 1 to 4 years
SELECT * FROM LEARNERS WHERE YEARSOFEXPERIENCE BETWEEN 1 AND 4;

-- 13.Display the records of those students who have less than 4 years of experience or source of joining is youtube or location is Chennai
-- Mutiple constraints and any one of them should be satisfied, then go for OR Operator in SQL
SELECT * FROM LEARNERS WHERE YEARSOFEXPERIENCE  > 4 OR SOURCEOFJOINING="YOUTUBE" OR LOCATION="CHENNAI";
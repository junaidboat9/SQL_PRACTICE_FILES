SHOW DATABASES;
DROP DATABASE project1;
CREATE DATABASE project1;
USE project1;
SHOW TABLES;
DROP TABLE COURSE;
CREATE TABLE COURSE(
COURSEID INT AUTO_INCREMENT,
COURSENAME VARCHAR(50) NOT NULL,
COURSEDURATION_MONTHS INT NOT NULL,
COURSEFEE INT NOT NULL,
PRIMARY KEY (COURSEID)
);
TRUNCATE TABLE COURSE; #TO DELETE ALL THE RECORD PRESENT IN THE TABLE 
INSERT INTO COURSE(COURSENAME,COURSEDURATION_MONTHS,COURSEFEE) Values("The Complete Excel Mastery Course",3,1499);
INSERT INTO COURSE(COURSENAME,COURSEDURATION_MONTHS,COURSEFEE) Values("DSA For Interview Preparation",2,4999);
INSERT INTO COURSE(COURSENAME,COURSEDURATION_MONTHS,COURSEFEE) Values("SQL Bootcamp",1,2999);
SELECT * FROM COURSE;

CREATE TABLE Learners(
Learner_Id INT AUTO_INCREMENT,
LearnerFirstName VARCHAR(50) NOT NULL,
LearnerLastName VARCHAR(50) NOT NULL,
LearnerPhoneNo VARCHAR(15) NOT NULL,
LearnerEmailID VARCHAR(50),
LearnerEnrollmentDate TIMESTAMP NOT NULL,
SelectedCourses INT NOT NULL,
YearsOfExperience INT NOT NULL,
LearnerCompany VARCHAR(50),
SourceOfJoining VARCHAR(50) NOT NULL,
Batch_Start_Date TIMESTAMP NOT NULL,
Location VARCHAR(50) NOT NULL,
PRIMARY KEY(Learner_Id),
UNIQUE KEY(LearnerEmailID),
FOREIGN KEY(SelectedCourses) REFERENCES Course(CourseID));

INSERT INTO Learners(LearnerFirstName,LearnerLastName,LearnerPhoneNo,LearnerEmailID,LearnerEnrollmentDate,SelectedCourses,YearsOfExperience,LearnerCompany,SourceOfJoining,Batch_Start_Date,Location) VALUES ("Akash", "Mishra", '9998887776', "akash@gmail.com", '2024-01-21', 1, 4, "Amazon", "LinkedIn", '2024-02-29', "Bengaluru");
INSERT INTO Learners(LearnerFirstName,LearnerLastName,LearnerPhoneNo,LearnerEmailID,LearnerEnrollmentDate,SelectedCourses,YearsOfExperience,LearnerCompany,SourceOfJoining,Batch_Start_Date,Location) VALUES("Rishikesh","Joshi","9950192388", "carjkop@gmail.com", '2024-03-19', 3, 2, "HCL", "Youtube", '2024-03-25', "Chennai");
INSERT INTO Learners(LearnerFirstName,LearnerLastName,LearnerPhoneNo,LearnerEmailID,LearnerEnrollmentDate,SelectedCourses,YearsOfExperience,LearnerCompany,SourceOfJoining,Batch_Start_Date,Location) VALUES("Jeevan","Hegde", "9657856732","jeevanhegdek@yahoo.co.in", '2024-01-15', 2, 0, "", "Linkedin", '2024-01-16', "Noida");
INSERT INTO Learners(LearnerFirstName,LearnerLastName,LearnerPhoneNo,LearnerEmailID,LearnerEnrollmentDate,SelectedCourses,YearsOfExperience,LearnerCompany,SourceOfJoining,Batch_Start_Date,Location) VALUES("Akhil","George","7689558930", "akhil.george.8743@gmail.com", '2024-03-13', 3, 4, "Accenture", "Community", '2024-03-25', "Bengaluru");
INSERT INTO Learners(LearnerFirstName,LearnerLastName,LearnerPhoneNo,LearnerEmailID,LearnerEnrollmentDate,SelectedCourses,YearsOfExperience,LearnerCompany,SourceOfJoining,Batch_Start_Date,Location)VALUES("Sidhish","Kumar","6475765443", "sidhishkumar@gmail.com",'2024-01-10', 1, 4, "Meta", "Youtube", '2024-03-29', "Bengaluru");
INSERT INTO Learners(LearnerFirstName,LearnerLastName,LearnerPhoneNo,LearnerEmailID,LearnerEnrollmentDate,SelectedCourses,YearsOfExperience,LearnerCompany,SourceOfJoining,Batch_Start_Date,Location) VALUES("NagaSai","Sreedhar","9182937061", "saisreedhar2001@gmail.com", '2024-03-17', 3, 4, "TCS", "Community", '2024-03-25', "Mumbai");
SELECT * FROM LEARNERS;


#DATA ANALYSIS
-- 1.Give me the record of the employee getting highest salary
USE TECHJB;
SELECT * FROM EMPLOYEE4 ORDER BY SALARY DESC LIMIT 1;

#DIFFRENT WAY 
SELECT MAX(SALARY) AS MAXIMUM_SALARY FROM EMPLOYEE4;
SELECT * FROM EMPLOYEE4 WHERE SALARY= (SELECT MAX(SALARY) FROM EMPLOYEE4);

-- 2.Give me the record of the employee getting highest salary and Location is mumbai 
SELECT * FROM EMPLOYEE4 WHERE location="mumbai" ORDER BY SALARY DESC LIMIT 1;

-- 3.Display the number of enrollments in the webiste of techforallwithpriya
SELECT COUNT(*) AS TOTAL_ENROLLMENT FROM LEARNERS;

-- 4.Display the number of enrollments for the courseid = 3[SQL Bootcamp]
SELECT COUNT(*) AS NO_ENROLLMENT FROM LEARNERS WHERE SELECTEDCOURSES=3;

-- 5.Count the number of learners enrolled in the month of Jan  
SELECT COUNT(*)  AS NO_LEANERS FROM LEARNERS WHERE LearnerEnrollmentDate  LIKE '%-01-%';

-- 6. Update the Jeevan data with years of experience as 1 and learner company as "Amazon"
UPDATE  LEARNERS SET YearsOfExperience = 2, LearnerCompany = 'Amazon' WHERE Learner_Id = 4;

-- 7. Count the number of companies where learners currently doing their job
SELECT COUNT(distinct  LearnerCompany) as company from learners;

 
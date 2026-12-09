SHOW DATABASES;# THESE IS USED TO SHOW THE DATA BASES PRESENT 
DROP DATABASE techjb;#these command is used to drop the data base
CREATE DATABASE techjb;#WE HAVE CREATED THE DATA BASE techjb
CREATE DATABASE IF NOT EXISTS techjb;  #THESE IS THE SECOND WAY OF CREATING THE DATA BASE
USE techjb; #THESE IS USED TO ENTER IN A DATABASE techjb
SELECT DATABASE();#THESE IS USED TO VERIFY THAT WE ARE WORKING ON THE SAME DATABASE
SHOW TABLES;# THESE IS USED TO SOW THE TABLES PRESENT IN A DATA BASE 
DROP TABLE employee2,employeee,employeee1,employeee3 ,employeee88;#THESE IS USED TO DROP THE TABLES ,HERE WE HAVE MULTIPLE TABLES SO WE DROP THEM
CREATE TABLE employee1(
      firstname  VARCHAR(50),
	  lastname   VARCHAR(50),
	  age        INT,
      location   VARCHAR(50)
);#HERE WE HAVE CREATED A TABLE employee1
CREATE TABLE employee2 (firstname VARCHAR(50),lastname VARCHAR(50),age INT);#HERE WE HAVE CREATED TABLE 2 NAME employee2, in one line 
DESC employee2;#THESE IS USED TO GIVE DETAILOF THE TABLES , SUCH AS THEIR DAT TYPE ETC

INSERT INTO employee1 VALUES("junaid","boat",19,"mumbai");#HERE WE ARE INSERTING THE VALUE IN THE TABLE employee1
INSERT INTO employee1 VALUES("saqib","mukadam",22,"mumbai");#HERE WE ARE INSERTING THE VALUE IN THE TABLE employee1
INSERT INTO employee1 VALUES("zeesahn","khan",19,"up");#HERE WE ARE INSERTING THE VALUE IN THE TABLE employee1
INSERT INTO employee1 VALUES("mustkhim","shaikh",23,"latur");#HERE WE ARE INSERTING THE VALUE IN THE TABLE employee1
INSERT INTO employee1 VALUES(NULL,"kokate",21,"banglore");#HERE WE ARE INSERTING THE VALUE IN THE TABLE employee1
INSERT INTO employee1 VALUES("khalid","kokate",21,"banglore");#HERE WE ARE INSERTING THE VALUE IN THE TABLE employee1
INSERT INTO employee1 (lastname,age,location) VALUES("MUKADAM",12,"RATNAGIRI");#HERE WE ARE INSERTING THE VALUE IN THE TABLE employee1
# BUT THE FIRST NAME IS NULL SO WE HAVE TO  DO THESE 
SELECT * FROM employee1;#THESE IS USED TO READ THE DATA PRESENT IN  THE TABLE
CREATE TABLE employee3(
	  employeeid INT  AUTO_INCREMENT primary key,
      firstname  VARCHAR(50) NOT NULL,
	  lastname   VARCHAR(50)NOT NULL,
	  age        INT NOT NULL,
      location   VARCHAR(50)NOT NULL
);#HERE WE HAVE CREATED A NEW TABLE employee3 IN THESE WE HAVE ADDED NOT NULL MEANS THERE WILL NEVER NULL VALUE AND
# ALSO WE HAVE ADDED PRIMARY KEY WHICH INDICATE NOT NULL AND UNIQUE VALUE 
#ALSO WE HAVE ADDED AUTO_INCREMN=ENT THESE AUTOMATICALLY FILLS THE VLAUES 
DESC employee3;
INSERT INTO employee3(firstname,lastname,age,location) VALUES("junaid","boat",19,"mumbai");#WE HAVE ADDED AUTO_INCREMENT THATS WHY WE HAVE TO WRITE ALL COLOUMNS NAME AT START 
INSERT INTO employee3(firstname,lastname,age,location) VALUES("saqib","mukadam",22,"mumbai");
INSERT INTO employee3(firstname,lastname,age,location) VALUES("zeesahn","khan",19,"up");
INSERT INTO employee3(firstname,lastname,age,location) VALUES("mustkhim","shaikh",23,"latur");
INSERT INTO employee3 (firstname,lastname,age,location)VALUES("khalid","kokate",21,"banglore");
INSERT INTO employee3(lastname,age,location) VALUES("MUKADAM",23,"RATNAGIRI");#THESE WILL NOT RUN IT WILL THROW THE ERROR BECAUSE WE HAVE ADDED NOT NULL AT START 

SELECT * FROM employee3;
SELECT FIRSTNAME,LASTNAME FROM employee3;#HERE WE HAVE READ ONLY THE FIRST AND LSATNAME FROM THE employee3  TABLE 
SELECT FIRSTNAME,LASTNAME FROM employee3 WHERE AGE>=20;#HERE WE HAVE READ ONLY THE FIRST AND LSATNAME  WHOSE AGE IS GREATER THAN OR EQUAL TO 20 FROM THE employee3  TABLE 
SELECT FIRSTNAME,LASTNAME,AGE FROM employee3 WHERE AGE>=20 ORDER BY AGE DESC;#HERE WE HAVE READ ONLY THE FIRST AND LSATNAME 
# WHOSE AGE IS GREATER THAN OR EQUAL TO 20  AND GAVE THE ORDER DESCENDING FROM THE employee3  TABLE  
SELECT FIRSTNAME,LASTNAME,AGE FROM employee3 WHERE AGE>=20 ORDER BY AGE DESC LIMIT 2;#HERE WE HAVE READ ONLY THE FIRST AND LASTTNAME  
#WHOSE AGE IS GREATER THAN OR EQUAL TO 20  AND GAVE THE ORDER DESCENDING AND ALSOGAVE THE LIMIT 2 MEANS ONLY 2 VALUES FROM THE employee3  TABLE 

CREATE TABLE employee4(
      employeeid  INT  PRIMARY KEY auto_increment,
      firstname VARCHAR(20)  NOT NULL,
      lastname   VARCHAR(20)  NOT NULL,
      salary    INT  NOT NULL,
      location  VARCHAR(20) NOT NULL 
);
#HERE WE HAVE CREATED THE NEW TABLE employee4
DESC employee4;

INSERT INTO employee4(firstname,lastname,salary,location) VALUES("junaid","boat",50000,"mumbai");
INSERT INTO employee4(firstname,lastname,salary,location) VALUES("sakib","mukadam",30000,"navi mumbai");
INSERT INTO employee4(firstname,lastname,salary,location) VALUES("zeeshan ","khan",40000,"up");
INSERT INTO employee4(firstname,lastname,salary,location) VALUES("khalid","kokate",20000,"vashi");
INSERT INTO employee4(firstname,lastname,salary,location) VALUES("mustkhim","shaikh",20000,"latur");
INSERT INTO employee4(firstname,lastname,salary,location) VALUES("ajay","singh",55000,"delhi");
INSERT INTO employee4(firstname,lastname,salary,location) VALUES("virat","kohli",60000,"banglore");
INSERT INTO employee4(firstname,lastname,salary,location) VALUES("rohit","sharma",700000,"mumbai");
INSERT INTO employee4(firstname,lastname,salary,location) VALUES("rohit","sharma",700000,"mumbai");

SELECT * FROM employee4;
SELECT DISTINCT firstname,lastname,salary,location FROM employee4;
SELECT firstname, lastname,salary FROM employee4 WHERE  salary<=50000 ORDER BY SALARY DESC LIMIT 2 ; #HERE WE WILL GET FIRST ,LAST NAME AND SALRY , 
#FOR THOSE PEOPLE THOSE PEOPLE WHOOSE SLARY IS LESS THAN OR EQUALTO 50000 ALSO WE GET THESE IN A DESECNDING ORDER BUT ONLY 2 VALUE 

UPDATE employee4 SET lastname="pathan" WHERE  employeeid=3;#THESE IS USED TO UPDATE THE VALUE PRESENT IN A TABLE 
UPDATE employee4 SET lastname="khan",firstname="salman" WHERE employeeid=2;#UPDATED MULTIPLE VALUES
DELETE FROM employee4 WHERE employeeid=4;#THESE IS USE TO DLETE THE VALUE OF EMPLOYEE ID 4

ALTER TABLE employee4 MODIFY firstname varchar(15);#THESE IS USE MODIFY THE TABLES COLUMN , DATA TYPES
ALTER TABLE employee4 RENAME COLUMN firstname TO f_name;
SELECT * FROM employee4;
ALTER TABLE employee4 DROP COLUMN location;

SELECT COUNT(*)AS total_employee FROM employee4;#THESE IS USE TO COUNT THE TOTAL  NUMBER OF EMPLOYEE PRESENT IN THE employee4 table
SELECT max(salary)AS maximumsalary FROM employee4;#THES EIS USED TO FIND THE MAXIMUM SALARY 
SELECT min(salary)AS minimumsalary FROM employee4;#THES EIS USED TO FIND THE MINIMUM SALARY 
SELECT sum(salary)AS totalcostforcompany  FROM employee4;#THESE IS USED TO GIVE THE SUM OF TOTALSALRY OF ALL THE EMPLOYEES 
SELECT AVG(SALARY)AS averagesalary FROM employee4;
SELECT * FROM employee4;
RENAME TABLE employee5 TO employee4;#THESE IS USE DTO RENAME THE TABLE NAME HERE WE HAVE CHANGE employee4 to employee5 
#SO THE DATA OF employee4 TABLE HAS BEEN TRANSFERED TO employee5
TRUNCATE TABLE employee2;#THESE IS USED TO DELTE ALL THE RECORD FROM THE TABLE employee2;

SHOW TABLES;
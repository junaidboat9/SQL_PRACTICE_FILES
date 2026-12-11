USE TECHJB;
SHOW TABLES;
SELECT *FROM EMPLOYEE4;
SELECT UPPER(LASTNAME) FROM EMPLOYEE4;#Converts text into capital letters (uppercase).
SELECT LOWER(FIRSTNAME) FROM EMPLOYEE4;#Converts text into small letters (lowercase)
SELECT CONCAT(FIRSTNAME," ",LASTNAME) AS FULLNAME FROM EMPLOYEE4;#Combines two or more strings into one string.
SELECT FIRSTNAME,LENGTH(FIRSTNAME) AS NAME_LENGTH FROM EMPLOYEE4;#Returns the length of a string in bytes in MySQL.
SELECT TRIM('   Rahul   ')  AS TRIM_NAME;#Removes extra spaces from the beginning and end of a string.
SELECT SUBSTRING('Junaid', 1, 3);#Extracts a specific number of characters from a string.Explanation: Junaid = Original string.,
#1 = Starting position,3 = Number of characters to extract.
SELECT REPLACE('Hello Rahul', 'Rahul', 'Aman');#Replaces a specific word or character with another value.
USE PROJECT1;
SELECT * FROM employee6 WHERE salary IS NULL;#Display employees whose salary is missing
SELECT * FROM employee6 WHERE salary IS NOT NULL;#Display employees whose salary is available.
SELECT * FROM employee6 WHERE location IN ('Mumbai', 'Pune');#Display employees whose location is either Mumbai or Pune.
SELECT * FROM employee6 WHERE location NOT IN ('Mumbai', 'Pune');#Display employees whose location is neither Mumbai nor Pune.
SELECT * FROM employee6 WHERE salary BETWEEN 30000 AND 45000; #Display employees whose salary is between 30,000 and 45,000, including both.
SELECT * FROM employee6 WHERE salary NOT BETWEEN 30000 AND 45000;#Display employees whose salary is below 30,000 or above 45,000.
SELECT CURRENT_DATE();
SELECT NOW();
SELECT YEAR('2026-12-11');
SELECT MONTH('2026-12-11');
SELECT DAY('2026-12-11');
SELECT DATE_FORMAT('2026-12-11', '%d-%m-%Y');

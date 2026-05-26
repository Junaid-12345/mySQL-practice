SELECT * 
FROM parks_and_recreation.employee_demographics;

SELECT first_name,
gender,
age,
(age + 10) * 10,
birth_date
FROM parks_and_recreation.employee_demographics;


SELECT DISTINCT gender
FROM parks_and_recreation.employee_demographics;

SELECT * FROM sys.sys_config WHERE value = 'OFF';
CREATE DATABASE my_db;
USE my_db;
CREATE TABLE doughnut_list
(
	doughnut_name varchar(10),
    doughtnut_type varchar(8)
);
SELECT * FROM my_db.doughnut_list;
#DESC doughnut_list;

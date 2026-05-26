SELECT * 
FROM employee_demographics;

SELECT *
FROM employee_salary;

#INNER JOINS
SELECT *
FROM employee_salary
INNER JOIN employee_demographics
	ON employee_salary.employee_id = employee_demographics.employee_id;

-- JOINS
SELECT sal.first_name,sal.last_name,occupation,gender,salary,age
FROM employee_salary AS sal
INNER JOIN employee_demographics AS demo
	ON sal.employee_id = demo.employee_id
ORDER BY age DESC
LIMIT 1;

SELECT *
FROM employee_salary
LEFT JOIN employee_demographics
	ON employee_salary.employee_id = employee_demographics.employee_id;
-- ####################################AMAZING CODE BURST MY BRAIN###################################################
SELECT 
    (SELECT COUNT(*) FROM employee_demographics) AS rows_in_employee_demographics,
    (SELECT COUNT(*) FROM employee_salary) AS rows_in_employee_salary;
#####################################################################################################################
-- Union
SELECT COUNT(*)
FROM(
	SELECT  first_name,last_name
	FROM employee_salary
	UNION ALL
	SELECT first_name,last_name
	FROM employee_demographics
) AS total_combined;

SELECT COUNT(*) AS rows_in_employee_demographics FROM employee_demographics;
SELECT * 
FROM employee_demographics 
WHERE age BETWEEN 40 AND 60;
SELECT * 
FROM employee_demographics
WHERE gender != 'female'

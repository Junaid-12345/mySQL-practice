-- JOINS challenge
-- #1. show firstname,lastname, occupation
SELECT * 
FROM  employee_demographics;

SELECT * 
FROM  employee_salary;

SELECT demo.first_name,demo.last_name,occupation
FROM employee_demographics AS demo
INNER JOIN employee_salary AS salary
	ON demo.employee_id = salary.employee_id;
    
-- #2. Show: first name,salary Only for employees earning above 70,000.
SELECT demo.first_name,salary
FROM employee_demographics AS demo
INNER JOIN employee_salary AS salary
	ON demo.employee_id = salary.employee_id
WHERE salary > 70000;

-- #3. Show: first name age, Salary Order from highest salary to lowest.
SELECT demo.first_name,salary,age
FROM employee_demographics AS demo
INNER JOIN employee_salary AS salary
	ON demo.employee_id = salary.employee_id
ORDER BY salary DESC;

-- #4. Find the average salary for each gender.
SELECT gender,AVG(salary) AS average_salary
FROM employee_demographics AS demo
INNER JOIN employee_salary AS salary
	ON demo.employee_id = salary.employee_id
GROUP BY gender;

-- #5 . Show all employees from demographics table even if they don't have salary information.
SELECT *
FROM employee_demographics AS demo
LEFT JOIN employee_salary AS salary
	ON 	demo.employee_id = salary.employee_id;
    
-- #6. Find employees whose salary data exists but demographic data is missing.
#SELECT salary.employee_id,salary.first_name,salary.last_name,occupation,salary,dept_id
SELECT *
FROM employee_demographics AS demo
RIGHT JOIN employee_salary AS salary
	ON demo.employee_id = salary.employee_id
WHERE demo.employee_id IS NULL;

-- #7. Show: first name,occupation, salary Only for employees older than 40.
SELECT demo.first_name,occupation,salary
FROM employee_demographics AS demo
INNER JOIN employee_salary AS salary
	ON demo.employee_id = salary.employee_id
WHERE demo.age > 40;

-- #8. Find the highest paid employee.
SELECT *
FROM employee_demographics AS demo
INNER JOIN employee_salary AS salary
	ON demo.employee_id = salary.employee_id
ORDER BY salary DESC
LIMIT 1;
-- #9. Count how many employees belong to each occupation.

SELECT occupation, COUNT(occupation) as Number_of_employees_per_occupation
FROM employee_salary
GROUP BY occupation;

-- #10. Find employees whose salary is ABOVE the average salary
-- SELECT occupation, AVG(salary)
-- FROM employee_salary
-- GROUP BY occupation
-- HAVING ;
SELECT *
FROM employee_salary AS salary
LEFT JOIN employee_demographics AS demo
	ON salary.employee_id = demo.employee_id;
#GROUP BY occupation;
SELECT demo.first_name,
       demo.last_name,
       salary.salary,
       occupation
FROM employee_salary AS salary
INNER JOIN employee_demographics AS demo
	ON salary.employee_id = demo.employee_id
WHERE salary.salary >
(
	SELECT AVG(salary)
	FROM employee_salary
);
-- #11. Join all tables together
SELECT *
FROM employee_demographics AS demo
INNER JOIN employee_salary AS salary
	ON demo.employee_id = salary.employee_id
INNER JOIN parks_departments AS pd
	ON pd.department_id = salary.dept_id;
    
-- #12. Return all employees whose salary is greater than the company average salary
SELECT *
FROM employee_salary WHERE salary > (SELECT AVG(salary) FROM employee_salary)
-- #13. Find the employee(s) with the maximum age.















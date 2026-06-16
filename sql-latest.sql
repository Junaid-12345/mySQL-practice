SELECT * 
FROM employee_demographics ORDER BY age DESC;
#JERRY Gergich is the oldest

SELECT * 
FROM employee_demographics WHERE gender= "female" AND age > 40;

SELECT * 
FROM employee_salary WHERE salary > 60000;

SELECT * 
FROM employee_salary ORDER BY salary DESC;

SELECT gender,COUNT(*) AS total_employees
FROM employee_demographics GROUP BY gender;

SELECT AVG(salary) 
FROM employee_salary GROUP BY occupation;

SELECT gender, AVG(age) AS AVERAGE_age 
FROM employee_demographics GROUP BY gender; 

SELECT dept_id, AVG(salary) AS avg_salary
FROM employee_salary
GROUP BY dept_id;

SELECT *,
CASE
	WHEN age <=30 THEN 'Young'
    WHEN age BETWEEN 31 AND 50 THEN 'Good night'
    WHEN age > 50 THEN 'Oops oldie'
END 
AS age_bracket
FROM employee_demographics
ORDER BY age_bracket
;
-- salary < 50000 = 5%
-- > 50000 = 7%
-- Finance = 10%
SELECT *,
CASE
	WHEN salary < 50000 THEN salary * (1 + 0.05)
	WHEN department_name = 'finance' THEN salary * 1.1
	WHEN salary > 50000 THEN salary * (1 + 0.07)
END AS new_salary
FROM employee_salary AS em_salary
INNER JOIN parks_departments
	ON em_salary.employee_id = parks_departments.department_id;
SELECT * 
FROM employee_demographics
WHERE employee_id IN (
	SELECT employee_id
    FROM employee_salary
    WHERE dept_id = 1
);
-- SUBQUEI
SELECT 
    CONCAT(first_name, ' ', last_name) AS name_of_employee,salary,
    (SELECT AVG(salary) FROM employee_salary) AS average_salary
FROM employee_salary;

SELECT 
	CONCAT(first_name, ' ', last_name) AS name_of_employee
FROM employee_demographics;


-- SUB QUERIES
SELECT SUM(`MAX(age)`) AS sum_max_age FROM
(
SELECT gender,MAX(age),MIN(age), AVG(age),SUM(age)
FROM employee_demographics
GROUP BY gender
)AS t;
-- WINDOW FUNCTION
SELECT gender, AVG(salary) OVER(PARTITION BY gender)
FROM employee_demographics AS demo
INNER JOIN employee_salary AS sal
	ON demo.employee_id = sal.employee_id;

SELECT demo.last_name,demo.first_name,gender,salary, SUM(salary) OVER(PARTITION BY gender ORDER BY demo.employee_id) AS rolling_total
FROM employee_demographics AS demo
INNER JOIN employee_salary AS sal
ON demo.employee_id = sal.employee_id;

SELECT demo.last_name,demo.first_name,gender,salary,
ROW_NUMBER() OVER()
FROM employee_demographics AS demo
INNER JOIN employee_salary AS sal
ON demo.employee_id = sal.employee_id;

SELECT demo.first_name,sal.last_name,salary
FROM employee_demographics demo
INNER JOIN employee_salary sal
	ON demo.employee_id = sal.employee_id
ORDER BY salary DESC LIMIT 1;

SELECT demo.first_name,sal.last_name,salary
FROM employee_demographics demo
INNER JOIN employee_salary sal
	ON demo.employee_id = sal.employee_id
WHERE salary = (SELECT MAX(salary) FROM employee_salary);

SELECT *,(SELECT salary FROM employee_salary WHERE demo.employee_id = employee_id) AS salary
FROM employee_demographics demo;
-- Remember that the subquery may only return one single value, 
-- so each time it runs, a row is returned. 
SELECT *
FROM employee_salary 
WHERE salary > (SELECT salary FROM employee_salary WHERE first_name IN('jerry'));

SELECT gender, AVG(salary),MIN(salary),MAX(salary),COUNT(gender) FROM 
(SELECT *,(SELECT salary FROM employee_salary WHERE demo.employee_id = employee_id) AS salary
FROM employee_demographics demo
ORDER BY gender) t
GROUP BY gender;

-- CTE'S(common table expression)
WITH CTE_example AS
(
SELECT gender, AVG(salary),MIN(salary),MAX(salary),COUNT(gender) FROM 
-- a temp table was created with an alias of "t" it shows all columns from demographics and salary column
	(SELECT *,(SELECT salary FROM employee_salary WHERE demo.employee_id = employee_id) AS salary
	FROM employee_demographics demo
	ORDER BY gender) ts
GROUP BY gender
)
SELECT *
FROM CTE_example;

SELECT *
FROM employee_demographics
WHERE employee_id IN
(
    SELECT employee_id
    FROM employee_salary
    WHERE dept_id = 1
);

select * from employee_demographics where gender = 'male';
select * from employee_demographics where gender != 'male';
select * from employee_demographics where birth_date <= '1980-01-01';
#Logical operators AND OR
select * from employee_demographics where (first_name = 'Leslie' and age = 44) OR age < 40;
#LIKE
SELECT * 
FROM employee_demographics 
WHERE first_name LIKE 'a%' OR first_name LIKE 'b%' ORDER BY first_name; 
#GROUP BY
SELECT gender,AVG(age),MAX(age), COUNT(age) FROM employee_demographics GROUP BY gender;
#ORDER BY
SELECT * FROM employee_demographics ORDER BY age DESC;
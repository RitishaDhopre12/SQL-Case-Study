use hr;
select * from Employees;

-- Problem Statements to be solved using - Where Clause--

select first_name, department_id from Employees where last_name= 'De Haan';
SELECT *  FROM Departments  WHERE department_name = 'Sales';  
select first_name, last_name, department_id, salary from Employees where salary>9700;
select * from Employees where hire_date<'1992-01-01';
select employee_id, first_name, job_id, department_id from Employees where department_id in (20,60,80);
select employee_id, first_name, job_id, department_id from Employees where department_id not in (20,60,80);
select last_name, phone_number, salary, manager_id from Employees where manager_id in (100,102,103);
select first_name, salary from Employees where first_name like '%e';
select last_name, department_id from Employees where last_name like  '_i%';
SELECT *  FROM Employees  
WHERE last_name LIKE '%L%'  
   OR last_name LIKE '%J%'  
   OR last_name LIKE '%H%'  
ORDER BY salary DESC;
select first_name, hire_date, salary, department_id from Employees where first_name not like '%A%' order by department_id asc;
select * from Employees where department_id is null;
SELECT CONCAT(first_name, ', ', last_name) AS full_name, salary  
FROM Employees  
WHERE salary NOT BETWEEN 7000 AND 15000  
ORDER BY full_name ASC;

-- Problem Statements to be solved using – SQL Scalar/Numeric Functions --
-- 1 --
SELECT LOWER(first_name) , UPPER(last_name) 
FROM employees
WHERE employee_id BETWEEN 80 AND 150;
-- 2--
SELECT first_name, last_name
FROM employees
WHERE LOWER(last_name) = 'king';
-- 3--
SELECT first_name, last_name, 
CONCAT(LEFT(first_name, 1), LEFT(last_name, 3), '@oracle.com') AS email
FROM employees;
SELECT first_name, last_name, 
       CONCAT(LEFT(first_name, 1), RIGHT(last_name, 3), '@oracle.com') AS email
FROM employees;
-- 4--
select concat(first_name,' ',last_name) as full_name from employees;
select concat(first_name,' ',last_name, hire_date) from employees;
-- 5--
select last_name from employees where length(last_name)>8;
-- 6--
select first_name, last_name, phone_number,
replace(phone_number, 515, 815) as new_phone_number from employees;

SELECT first_name, last_name, phone_number, 
       CASE 
           WHEN phone_number LIKE '515%' THEN REPLACE(phone_number, '515', '815') 
           ELSE phone_number 
       END AS new_phone_number
FROM employees;

-- 7--
SELECT first_name, 
       salary, 
       salary * 1.12 AS salary_after_raise, 
       ROUND(salary * 1.12) AS rounded_salary, 
       FLOOR(salary * 1.12) AS floored_salary
FROM employees;

-- 8--
SELECT first_name, 
       hire_date, 
       hire_date - INTERVAL 10 DAY AS hire_date_minus_10_days, 
       hire_date + INTERVAL 1 MONTH AS hire_date_plus_1_month, 
       DATEDIFF(CURRENT_DATE, hire_date) AS days_since_hire
FROM employees;

-- 9--
SELECT first_name, 
       last_name, 
       hire_date, 
       TIMESTAMPDIFF(MONTH, hire_date, CURRENT_DATE) AS months_worked, 
       TIMESTAMPDIFF(YEAR, hire_date, CURRENT_DATE) AS years_worked
FROM employees;
 -- 10--
SELECT first_name, 
       hire_date, 
       hire_date + INTERVAL 1 year AS hire_date_plus_1_year
FROM employees; 

-- 11--
SELECT first_name, 
       hire_date, 
       DATE_ADD(hire_date, INTERVAL (YEAR(hire_date) + 1 - YEAR(hire_date)) YEAR) AS rounded_hire_year,
       DATE_ADD(hire_date, INTERVAL (MONTH(hire_date) + 1 - MONTH(hire_date)) MONTH) AS rounded_hire_month
FROM employees;

-- 12--
SELECT first_name, 
       DAY(hire_date) AS hire_day, 
       YEAR(hire_date) AS hire_year
FROM employees;

-- 13--
SELECT UPPER(last_name) AS last_name, 
       FORMAT(salary, 3) AS formatted_salary, 
       DATE_FORMAT(hire_date, '%d/%m/%Y') AS formatted_hire_date
FROM employees
WHERE last_name LIKE 'D%' OR last_name LIKE 'K%';

-- 14--
SELECT first_name, 
       last_name, 
       salary, 
       IFNULL(commission_pct, 0) AS commission_percentage
FROM employees;
SELECT first_name, 
       last_name, 
       salary, 
       IFNULL(commission_pct, 'No Commission') AS commission_percentage
FROM employees;

-- 15--
SELECT first_name, 
       last_name, 
       salary, 
       IF(salary BETWEEN 0 AND 5000, 'A', 
          IF(salary BETWEEN 5001 AND 15000, 'B', 
             IF(salary BETWEEN 15001 AND 20000, 'C', 'D')
          )
       ) AS salary_grade
FROM employees;

-- Problem Statements to be solved using – Basic Select Statements--
-- 1--
select employee_id, first_name, last_name, phone_number, department_id  from Employees;
-- 2--
select first_name, last_name, hire_date, salary, salary * 1.12 AS ANNUAL_SAL from Employees;
-- 3--
SELECT CONCAT(last_name, ' ', first_name) AS FULL_NAME, 
       CONCAT(phone_number, ' - ', email) AS CONTACT_DETAILS
FROM employees;
-- 4-- 
SELECT DISTINCT manager_id 
FROM employees
WHERE manager_id IS NOT NULL;
-- 5--
select concat(last_name,' ',job_id) as EMPLOYEE_AND_TITLE from Employees;
-- 6--
select first_name as FN, last_name as LN, salary as SAL, concat(hire_date,' ',"HD") as HD from Employees;
-- 7--
select distinct salary from employees where salary is not null;
-- 8--
SELECT DISTINCT department_id, job_id 
FROM employees;

-- Problem Statements to be solved using – Group By--
-- 1--
SELECT last_name 
FROM employees 
ORDER BY last_name ASC 
LIMIT 1;
-- 2--
SELECT last_name 
FROM employees 
ORDER BY last_name desc 
LIMIT 1;
-- 3--
SELECT COUNT(*) AS total_rows 
FROM employees;
-- 4--
select count(commission_pct) from employees where commission_pct is not null;
-- 5--
select count(*) from employees where commission_pct is null;
-- 6--
SELECT 
    MAX(salary) AS highest_salary, 
    MIN(salary) AS lowest_salary, 
    AVG(salary) AS average_salary 
FROM employees;

-- Problem Statements to be solved using - GROUP BY and HAVING Clauses--
-- 7--
SELECT department_id, AVG(salary) AS average_salary 
FROM employees 
GROUP BY department_id;

SELECT department_id, AVG(salary) AS average_salary 
FROM employees 
WHERE department_id IN (50, 80) 
GROUP BY department_id;

-- 8--
SELECT job_id, COUNT(*) AS num_employees 
FROM employees 
GROUP BY job_id;

SELECT job_id, COUNT(*) AS num_employees 
FROM employees 
WHERE salary > 10000 
GROUP BY job_id;

SELECT job_id, COUNT(*) AS num_employees 
FROM employees 
GROUP BY job_id 
HAVING COUNT(*) > 2;

-- 9--
SELECT department_id, job_id, AVG(salary) AS average_salary 
FROM employees 
GROUP BY department_id, job_id;

-- 10--
SELECT manager_id, MAX(salary) AS highest_salary  
FROM employees  
GROUP BY manager_id;

SELECT manager_id, MAX(salary) AS highest_salary  
FROM employees  
WHERE salary > 10000  
GROUP BY manager_id;

-- 11--
SELECT job_id, MIN(salary)  
FROM employees  
GROUP BY job_id  
HAVING MIN(salary) > 7000;
-- 12--
SELECT department_id, AVG(salary) AS avg_salary  
FROM employees  
WHERE department_id BETWEEN 20 AND 80  
GROUP BY department_id  
HAVING AVG(salary) > 9000;

-- Problem Statements to be solved using – SQL Sub-Queries--
-- 1--
SELECT first_name, salary  
FROM employees  
WHERE salary > (SELECT salary FROM employees WHERE employee_id = 103);
-- 2--
SELECT department_id, department_name  
FROM departments  
WHERE location_id = (SELECT location_id FROM departments WHERE department_id = 90);
-- 3--
SELECT last_name, hire_date  
FROM employees  
WHERE hire_date > (SELECT hire_date FROM employees WHERE employee_id = 101);
-- 4--
SELECT first_name, last_name, department_id  
FROM employees  
WHERE department_id = (SELECT department_id FROM departments WHERE department_name = 'Sales');
-- 5--
SELECT department_id, department_name  
FROM departments  
WHERE location_id = (SELECT location_id FROM locations WHERE city = 'Toronto');
-- 6--
SELECT first_name, salary, department_id  
FROM employees  
WHERE department_id = (SELECT department_id FROM employees WHERE employee_id = 124);
-- 7--
SELECT first_name, salary, department_id  
FROM employees  
WHERE salary > (SELECT AVG(salary) FROM employees);
-- 8--
SELECT first_name, salary, department_id  
FROM employees  
WHERE salary IN (SELECT salary FROM employees WHERE department_id = 20);

-- Problem Statements to be solved using – Inner JOIN--
-- 1--
SELECT e.first_name, e.last_name, e.department_id, d.department_name  
FROM employees e  
INNER JOIN departments d ON e.department_id = d.department_id;

SELECT e.first_name, e.last_name, e.department_id, d.department_name  
FROM employees e  
INNER JOIN departments d ON e.department_id = d.department_id  
WHERE e.department_id IN (50, 90);

-- 2--
SELECT d.department_name, l.city, l.state_province  
FROM departments d  
INNER JOIN locations l ON d.location_id = l.location_id;

SELECT CONCAT(e.first_name, ' ', e.last_name) AS full_name,  
       d.department_name, l.city, l.state_province  
FROM employees e  
INNER JOIN departments d ON e.department_id = d.department_id  
INNER JOIN locations l ON d.location_id = l.location_id;

SELECT CONCAT(e.first_name, ' ', e.last_name) AS full_name,  
       d.department_name, l.city, l.state_province  
FROM employees e  
INNER JOIN departments d ON e.department_id = d.department_id  
INNER JOIN locations l ON d.location_id = l.location_id  
WHERE e.last_name LIKE '%a%';

-- Problem Statements to be solved using – Self JOIN--
-- 4--
SELECT e.last_name AS employee_last_name,  
       m.last_name AS manager_last_name  
FROM employees e  
JOIN employees m ON e.manager_id = m.employee_id;

SELECT e.last_name AS employee_last_name,  
	m.last_name  AS manager_last_name  
FROM employees e  
LEFT JOIN employees m ON e.manager_id = m.employee_id;

-- 5--
SELECT first_name, last_name, department_id FROM Employees
WHERE department_id in (SELECT department_id FROM Employees WHERE last_name= 'King');
-- or--
SELECT e1.first_name, e1.last_name, e1.department_id  
FROM Employees e1  
JOIN Employees e2  
ON e1.department_id = e2.department_id  
WHERE e1.last_name = 'King';

-- 6--
SELECT last_name, salary  
FROM Employees  
WHERE salary < (SELECT salary FROM Employees WHERE employee_id = 103);
-- or--
SELECT e1.last_name, e1.salary  
FROM Employees e1  
JOIN Employees e2  
ON e2.employee_id = 103  
WHERE e1.salary < e2.salary;











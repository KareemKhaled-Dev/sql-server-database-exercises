--Select all columns from the "Employees" table.
select *
from sales.employees
--Select only the "Name" and "Salary" columns from the "Employees" table.
select first_name +' '+last_name name , salary 
from sales.employees

--Select distinct values of the "DeptName" column from the "Employees" table
ALTER TABLE sales.employees ADD DeptName VARCHAR(50)

SELECT DISTINCT DeptName
FROM sales.employees

-- 4. Select the top 5 records from the "Employees" table.
SELECT TOP 5 *
FROM sales.employees
ORDER BY employee_id

-- 5. Select all records from the "Employees" table, ordered by "Salary" in descending order.
SELECT *
FROM sales.employees
ORDER BY salary DESC

-- 6. Select the first 10 records from the "Employees" table, starting from the third record.
SELECT *
FROM sales.employees
ORDER BY employee_id
OFFSET 2 ROWS
FETCH NEXT 10 ROWS ONLY

-- 7. Select the average salary from the "Employees" table.
SELECT AVG(salary) AS average_salary
FROM sales.employees

-- 8. Select the maximum and minimum salaries from the "Employees" table.
SELECT MAX(salary) AS max_salary, MIN(salary) AS min_salary
FROM sales.employees

-- 9. Select the top 3 highest salaries from the "Employees" table.
SELECT TOP 3 salary
FROM sales.employees
ORDER BY salary DESC

-- 10. Select all records from the "Employees" table, ordered by "Name" in ascending order.
SELECT *
FROM sales.employees
ORDER BY first_name ASC, last_name ASC

-- 11. Select the first 5 records starting from the second record, ordered by "Salary" in descending order.
SELECT *
FROM sales.employees
ORDER BY salary DESC, employee_id ASC
OFFSET 1 ROWS
FETCH NEXT 5 ROWS ONLY

-- 12. Select the sum of all salaries from the "Employees" table.
SELECT SUM(salary) AS total_salary
FROM sales.employees

-- 13. Select employees with a salary between 40000 and 60000, ordered by salary in ascending order.
SELECT *
FROM sales.employees
WHERE salary BETWEEN 40000 AND 60000
ORDER BY salary ASC

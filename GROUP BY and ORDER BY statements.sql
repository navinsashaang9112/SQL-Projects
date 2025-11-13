SELECT *
FROM parks_and_recreation.employee_demographics;

# GROUP BY statement uses grouping of like values in rows for the chosen column
SELECT gender , age
FROM parks_and_recreation.employee_demographics
GROUP BY gender ,age ;

#GROUP BY statement using aggregate functions.
SELECT occupation , AVG(salary) , Max(dept_id) , COUNT(employee_id)
FROM parks_and_recreation.employee_salary
GROUP BY occupation;

#ORDER BY statement orders stuff in ascending or descending order.alter
SELECT first_name , last_name , occupation, salary 
FROM parks_and_recreation. employee_salary
ORDER BY occupation ASC, first_name ASC , last_name ASC ,Salary DESC;

SELECT * 
FROM parks_and_recreation.employee_demographics;

#HAVING STATEMENT is like the where statement but specifically used to perform operations just after the GROUP BY statements completes grouping row values. WHERE won be helpful here so we use HAVING.
SELECT gender , AVG(age)
FROM parks_and_recreation.employee_demographics
GROUP BY gender;


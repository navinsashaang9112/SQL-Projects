SELECT * 
FROM parks_and_recreation.employee_demographics;

SELECT * 
FROM parks_and_recreation.employee_salary;


#CASE statement is used to build logical SQL subqueries.alter

SELECT first_name ,last_name, CONCAT(first_name , ' ', last_name) as full_name, salary,
CASE
    WHEN salary > 50000 THEN salary * 1.05
    WHEN salary > 70000 THEN salary * 1.07
    WHEN salary  < 50000 THEN salary *1.02	
    WHEN salary = 50000 THEN salary * 1.04
END as pay_bracket,

CASE
	WHEN dept_id = 6 THEN salary *.10
    WHEN dept_id!=6 THEN 'No Bonus'
END as Bonus
FROM parks_and_recreation.employee_salary;


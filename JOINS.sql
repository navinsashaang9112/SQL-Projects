#JOINS 
SELECT *
FROM parks_and_recreation.employee_demographics;

SELECT * 
FROM parks_and_recreation.employee_salary;

#INNER JOIN joins only matching columns from both the tables and skips the non matching values

SELECT dem.employee_id , dem.first_name , dem.last_name , dem.age , sal.occupation , sal.salary, sal.dept_id
FROM parks_and_recreation.employee_demographics as dem
INNER JOIN employee_salary as sal
     ON dem.employee_id = sal.employee_id;
     
# LEFT OUTTER JOIN retruns all values from the left side table and only matching values from the right side table.

SELECT dem.employee_id , dem.first_name , dem.last_name , dem.age , sal.occupation , sal.salary, sal.dept_id
FROM parks_and_recreation.employee_demographics as dem
LEFT JOIN employee_salary as sal
     ON dem.employee_id = sal.employee_id;
     
# RIGHT OUTTER JOIN  retruns all values from the right side table and only matching values from the left  side table.

SELECT dem.employee_id , dem.first_name , dem.last_name , dem.age , sal.occupation , sal.salary, sal.dept_id
FROM parks_and_recreation.employee_demographics as dem
RIGHT JOIN employee_salary as sal
     ON dem.employee_id = sal.employee_id;		
     
#SELF JOIN is used to join a table with itself

SELECT emp_1.employee_id as emp_id,
emp_1.first_name as first_name_santa,
emp_1.last_name as last_name_sanata,
emp_2.first_name as emp_first_name,
emp_2.last_name as emp_last_name
FROM parks_and_recreation.employee_salary as emp_1
JOIN parks_and_recreation.employee_salary as emp_2
     ON emp_1.employee_id +1 = emp_2.employee_id;
     
     
# Joining multiple tables: In this scenario there is a reference table with the same values as tables from one of the joins and it usually never changes.alter

SELECT dem.employee_id as emp_id,
       dem.first_name as F_name,
       dem.last_name as L_name,
       dem.age as age,
       sal.occupation as occupation,
       sal.salary as salary,
	   pd.department_id as dept_id,
       pd.department_name as dept_name
       
FROM parks_and_recreation.employee_demographics as dem
INNER JOIN parks_and_recreation.employee_salary as sal
      ON dem.employee_id= sal.employee_id
INNER JOIN parks_and_recreation.parks_departments as pd
	  ON sal.dept_id = pd.department_id;
      

SELECT *
FROM parks_and_recreation.parks_departments;
 

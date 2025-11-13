#Stored procedures are essentially like functions in pytrhon you define them and can call theminternally again .We use DELIMITER function define what we willconsider as end of statement / query Need to use begin and end statements for proper struucture.

USE parks_and_recreation;
DELIMITER $$

CREATE PROCEDURE my_procedure_3 (employee_id_p INT)
BEGIN
SELECT dem.first_name as f_name , dem.last_name as l_name , sal.occupation as work , sal.salary as pay
FROM parks_and_recreation.employee_demographics as dem
JOIN parks_and_recreation.employee_salary as sal
	ON dem.employee_id = sal.employee_id
WHERE dem.employee_id = employee_id_p;

SELECT  first_name , last_name ,salary
FROM parks_and_recreation.employee_salary
WHERE salary > 50000 AND employee_id = employee_id_p;
END $$
DELIMITER ;

CALL my_procedure_3(1);


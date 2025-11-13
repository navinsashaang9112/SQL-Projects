SELECT sal.first_name as F_Name , sal.last_name as l_Name, dem.age as age , dem.gender as gender , sal.occupation as department, sal.salary as salary,
SUM(salary) OVER (PARTITION BY gender) as pay_bracket
FROM parks_and_recreation.employee_salary as sal
INNER JOIN parks_and_recreation.employee_demographics as dem
	ON sal.employee_id = dem.employee_id;

#ROW_NUM and RNAK_NUm are used for assigning numbers to the rows which we are using for partioning in window function. Row_num doesnt do duplicates , Rank and dense_rank does duplicates owever after the duplicate row num goes by position to assign next values whiklst dense_rank goes by numerical value to assign the next value.
SELECT sal.first_name as F_Name , sal.last_name as l_Name, dem.age as age , dem.gender as gender , sal.occupation as department, sal.salary as salary,
SUM(salary) OVER (PARTITION BY occupation ORDER BY salary DESC ) as pay_bracket,
ROW_NUMBER() OVER (PARTITION BY occupation ORDER BY salary DESC )  as row_num,
RANK() OVER (PARTITION BY occupation ORDER BY salary DESC ) as rank_num,
DENSE_RANK() OVER (PARTITION BY occupation ORDER BY salary DESC ) as dense_rank_num
FROM parks_and_recreation.employee_salary as sal
INNER JOIN parks_and_recreation.employee_demographics as dem
	ON sal.employee_id = dem.employee_id;


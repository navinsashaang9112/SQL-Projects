#CTE stands for Commmon Table expression withw ich you can write subqueries and reference it as tables in main query. 
# It starts with a WITH clause followed by CTE_Name and as
 WITH CTE_EG AS (
SELECT employee_id,first_name , last_name, occupation , salary
FROM parks_and_recreation.employee_salary
WHERE salary>25000
),

CTE_PG AS(
SELECT employee_id ,age 
FROM parks_and_recreation.employee_demographics
WHERE age > 30
)

SELECT *
FROM CTE_EG
LEFT JOIN CTE_PG 
	ON CTE_EG.employee_id = CTE_PG.employee_id;

#normal select,Always remeber to adda semi-colon at the end of a comment.
SELECT first_name , last_name , age ,birth_date
FROM parks_and_recreation.employee_demographics;

#select statement manipulated

SELECT first_name , last_name , age ,birth_date, age+10 as increment
FROM parks_and_recreation.employee_demographics;

#select distinct
SELECT DISTINCT gender
FROM parks_and_recreation.employee_demographics


--DATA MANIPULATION Exercises:
--Select all columns from the "employees" table.
select * from Sales.employees
--Retrieve only the "first_name" and "last_name" columns from the "employees" table.
select first_name,last_name from Sales.employees
--Retrieve "full name" as a one column from "first_name" and "last_name" columns from the "employees" table.
select first_name+' '+ last_name  as full_name
from Sales.employees 
--Show the average salary of all employees. (Use AVG() function)
select AVG(salary) from Sales.employees
--Select employees whose salary is greater than 50000.
select * from Sales.employees
where salary > 50000
--Retrieve employees hired in the year 2020.
select * from Sales.employees 
where hire_date like '2020%'
--List employees whose last names start with 'S'.
select * from Sales.employees 
where last_name like 'S%'
--Display the top 10 highest-paid employees.
select top(10) *  from Sales.employees 
order by salary DESC
--Find employees with salaries between 40000 and 60000. انا مختار الرينج من 5000 الي 10000 بس علشان كدة اغير الرقم
select * from Sales.employees
where salary between 6000 and 9000 
--Show employees with names containing the substring 'man'.
select * from Sales.employees 
where concat(first_name ,' ' ,last_name) like '%man%'
--Display employees with a NULL value in the "hire_date" column.
select * from Sales.employees 
where hire_date like'NULL'
--Select employees with a salary in the set (40000, 45000, 50000).
select * from Sales.employees 
where salary in (40000, 45000, 50000)

--Retrieve employees hired between '2020-01-01' and '2021-01-01'. انا محدد الرنج من 1980 الي 2010 علشان كده غيرت الارقام
select * from Sales.employees 
where hire_date between '2000-01-01' and '2009-01-01'
--List employees with salaries in descending order.
select * from Sales.employees 
order by salary DESC
--Show the first 5 employees ordered by "last_name" in ascending order.
select top(5) * from Sales.employees 
 order by last_name asc
--Display employees with a salary greater than 55000 and hired in 2020.
select * from Sales.employees
where salary > 5500
--Select employees whose first name is 'John' or 'Jane'.
select * from Sales.employees
where first_name in('John','Jane')
--List employees with a salary ≤ 55000 and a hire date after '2022-01-01'.
select * from Sales.employees
where salary <= 55000 and hire_date > '2022-01-01'
--Retrieve employees with a salary greater than the average salary.
select * from Sales.employees
where salary > (select avg(salary)from Sales.employees)
--Display the 3rd to 7th highest-paid employees. (Use OFFSET and FETCH)
select * from Sales.employees
order by salary desc
offset 2 rows
fetch next 5 rows only

--List employees hired after '2021-01-01' in alphabetical order.
select * from Sales.employees
where hire_date > '2021-01-01' 
order by first_name asc
--Retrieve employees with a salary > 50000 and last name not starting with 'A'.
select * from Sales.employees
where salary > 5000 and last_name like '^A%'

--Display employees with a salary that is not NULL.
select * from Sales.employees
where salary is not NULL
--Show employees with names containing 'e' or 'i' and a salary > 45000.
select * from Sales.employees
where salary > 45000 and  (
      first_name LIKE '%e%'
      or first_name LIKE '%i%'
      or last_name LIKE '%e%'
      or last_name LIKE '%i%'
  )



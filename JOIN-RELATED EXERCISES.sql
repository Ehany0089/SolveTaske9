--JOIN-RELATED EXERCISES

--Create a new table named "departments" with columns:
create table Sales.departments(
--department_id (Primary Key, INT),
department_id int Primary Key,
--department_name (VARCHAR),
department_name VARCHAR,
--manager_id (INT, references "employees".employee_id).
manager_id int ,
foreign key(manager_id) references Sales.employees(employee_id)
)


--Assign each employee to a department by creating a "department_id" column in "employees" 
--and making it a foreign key referencing "departments".department_id.
alter table Sales.employees 
add department_id int,
foreign key (department_id) references Sales.departments(department_id)
--Retrieve all employees with their department names (Use INNER JOIN).
select *,department_name from 
Sales.employees  e
join Sales.departments d
on e.department_id = d.department_id
--Retrieve employees who don’t belong to any department (Use LEFT JOIN and check for NULL).
select e.*
from Sales.employees AS e
LEFT JOIN Sales.departments AS d
    ON e.department_id = d.department_id
where d.department_id IS NULL;
--Show all departments and their employee count (Use JOIN and GROUP BY).
SELECT 
    d.department_name,
    COUNT(e.employee_id) AS employee_count
FROM Sales.departments AS d
LEFT JOIN Sales.employees AS e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;
--Retrieve the highest-paid employee in each department (Use JOIN and MAX(salary)).
select
    d.department_name,
    e.first_name,
    e.last_name,
    e.salary
from Sales.employees AS e
 JOIN Sales.departments AS d
    ON e.department_id = d.department_id
where e.salary = (
   select max(e2.salary)
  from Sales.employees AS e2
    where e2.department_id = e.department_id
)





-- part 1 :
-- create a table employees with columns: id, firstname, lastname, salary.
create table employees (
    id int primary key identity,
    firstname varchar(50),
    lastname varchar(50),
    salary decimal(10,2)
)

-- 1- create a stored procedure named getallemployees that selects all rows from employees.
go
create procedure getallemployees
as
begin
    select *
    from employees;
end
go

-- 2- create a stored procedure gethighsalaryemployees with one input parameter @minsalary
-- which select all employees with salary > @minsalary
create procedure gethighsalaryemployees
    @minsalary decimal(10,2)
as
begin
    select *
    from employees
    where salary > @minsalary;
end

-- 3- create addemployee sp with @firstname, @lastname, @salary
-- which insert a new row into employees.
go
create procedure addemployee
    @firstname varchar(50),
    @lastname varchar(50),
    @salary decimal(10,2)
as
begin
    insert into employees (firstname, lastname, salary)
    values (@firstname, @lastname, @salary);
end

-- part 2 :
-- create a table employeelog(id, employeeid, action, actiondate).
create table employeelog (
    id int primary key identity(1,1),
    employeeid int,
    action varchar(50),
    actiondate datetime
)

-- create after insert trigger which automatically log when a new employee is added.
go
create trigger trg_afterinsertemployee
on employees
after insert
as
begin
    insert into employeelog (employeeid, action, actiondate)
    select
        id,
        'insert',
        getdate()
    from inserted;
end

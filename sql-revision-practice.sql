/*Question 1 of 10 — Easy

Assume there’s a table called Employees with columns EmployeeID, firstName, and lastname.

Write a query to display all columns and rows from the Employees table.*/

select EmployeeID,firstName,lastname from employees;

/*Question 2 of 10 — Easy

Using the Employees table, write a query to display only the employees whose Salary is greater than 50000. Show their Name and Salary.*/

select  name, salary   from employees where salary>50000;

/*Write a query to show employees whose salary is between 30,000 and 60,000, inclusive. Show their Name and Salary.*/

select name,salary from employees  where salary between 30000 and 60000;


/*Question 4 of 10 — Easy

Write a query to show employees whose Name starts with the letter A. Display only Name.*/
 select  firstname from employees where firstname like 'A%';

/* Question 5 of 10 — Easy to medium
Write a query to list all employees ordered by Salary from highest to lowest. Show Name and Salary.*/

select name,salary from employees order by salary desc;

/*Question 6 of 10 — Medium

Write a query to show the 3 highest-paid employees. Display Name and Salary, with the highest salary first.*/

select  top (3) name,salary from employees order by salary  desc;

/*Write a query to count how many employees are in the Employees table. Alias the result as EmployeeCount.*/

select count(*)  as EmployeeCount  from employees;

/*Question 8 now: write a query for the average salary of all employees, with the result named AverageSalary.*/

select avg (salary) as AverageSalary from employees;

/*Question 9 of 10 — Medium
Write a query to show employees whose salary is less than 30,000. Display their Name and Salary.*/
select name,salary  from employees where salary<30000;

/*Question 10 of 10 — Medium

Write a query to show employees whose salary is missing (NULL). Display their Name and Salary.*/

select name, salary  from employees where salary is  null;
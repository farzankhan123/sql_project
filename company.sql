USE FARZAN;
select * from dept_manager;
select * from salaries;
#1. Access first and last name of employees
SELECT first_name,last_name from emp;
#2. department number and names
select dep_no,dep_name from department;
#3. total number of employee
select count(*) emp_no from emp ;
#4. average salaries of all employees
select AVG(SALARY) FROM salaries
#5. Retrieve the birth date and hire date of employee with emp_no 10003.
SELECT emp_no,birth_date,hire_date FROM emp where emp_no=10003
#6. finding title of all employees
select title from employee_title
#7. Get the total number of departments.
select count(*) dept_no from dept_emp;
#8. Retrieve the department number and name where employee with emp_no 10004 works.
select dept_no from dept_manager where emp_no=10004;
#. Find the gender of employee with emp_no 10007.
select gender from emp where emp_no=10007
#10. Retrieve the names of all managers along with their department names.
select e.first_name,e.last_name,t.title from emp e join employee_title as t on e.emp_no=t.emp_no where title="manager"

#11.Find  department with the highest number of employees. 
select d.dep_no,d.dep_name, count(de.emp_no) as employee_count
from dept_manager de 
join department d  on de.dept_no= d.dep_no
group by d.dep_no, d.dep_name
order by employee_count desc 
limit 1;

#12. Retrieve the employee number, first name, last name, and salary of employees earning more than $60,000.
select e.emp_no,e.first_name,e.last_name,s.salary from emp e
join salaries as s on e.emp_no=s.emp_no 
where salary>60000;
#13. Get the average salary for each department.
select de.dep_name,avg(s.salary) as average_salary
from salaries s 
join dept_manager as d on s.emp_no= d.emp_no 
join department as de on d.dep_no=de.dep_no
group by de.dep_name;


#14. Retrieve the employee number, first name, last name, and title of all employees who are currently managers.
SELECT
    e.emp_no,
    e.first_name,
    e.last_name,
    t.title
FROM
    emp AS e
JOIN
    employee_title AS t ON e.emp_no = t.emp_no
WHERE
    t.title = 'Manager';
#15. Find the total number of employees in each department.

SELECT d.dep_name, COUNT(de.emp_no) AS total_employees
FROM dept_manager de
JOIN department d ON de.dep_no = d.dep_no
GROUP BY d.dep_name;



#16. Get the department number, name, and average salary for departments with more than 3 employees.
SELECT d.dep_no, d.dep_name, AVG(s.salary) AS average_salary
FROM dept_manager de
JOIN department d ON de.dept_no = d.dep_no
JOIN salaries s ON de.emp_no = s.emp_no
GROUP BY d.dep_no, d.dep_name
HAVING COUNT(de.emp_no) > 3;	
#17. Retrieve the employee number, first name, last name, and title of all employees hired in 2005.
SELECT e.emp_no, e.first_name, e.last_name, t.title,hire_date
FROM employee_title t
JOIN emp e ON e.emp_no = t.emp_no
WHERE YEAR(STR_TO_DATE(e.hire_date, '%d-%m-%Y')) = 2005;	
#18. Retrieve the employee number, first name, last name, and salary of employees hired before the year 2005.
SELECT e.emp_no, e.first_name, e.last_name, s.salary
FROM emp e
JOIN salaries s ON e.emp_no = s.emp_no
WHERE e.hire_date < '2005-01-01'; 				
#19. Get the department number, name, and total number of employees for departments with a female manager.
SELECT d.dep_no, d.dep_name, COUNT(de.emp_no) AS total_employees
FROM department d
JOIN dept_manager dm ON d.dep_no = dm.dep_no
JOIN emp e ON dm.emp_no = e.emp_no
JOIN dept_manager de ON d.dep_no = de.dep_no
WHERE e.gender = 'F'
GROUP BY d.dep_no, d.dep_name;	
#20. Get the total number of employees who have held the title "Senior Manager."8
SELECT COUNT(DISTINCT emp_no) AS total_senior_managers
FROM employee_title
WHERE title = 'Senior Manager'; 
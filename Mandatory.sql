CREATE DATABASE IF NOT EXISTS tech_company DEFAULT CHARACTER SET utf8;
USE tech_company;
DROP TABLE if exists employees;
DROP TABLE if exists departments;

CREATE TABLE departments (
                             department_number INTEGER,
                             department_name VARCHAR(30),
                             office_location VARCHAR(30),
                             PRIMARY KEY (department_number)
);

CREATE TABLE employees (
                           employee_number INTEGER,
                           employee_name VARCHAR(30),
                           job_title VARCHAR(30),
                           manager_id INTEGER,
                           hire_date DATE,
                           salary DECIMAL(10,2),
                           commission DECIMAL(10,2),
                           department_number INTEGER,
                           PRIMARY KEY (employee_number),
                           FOREIGN KEY (department_number) REFERENCES departments(department_number)
);


INSERT INTO departments (department_number, department_name, office_location) VALUES (10, 'ACCOUNTING', 'NEW YORK');
INSERT INTO departments (department_number, department_name, office_location) VALUES (20, 'RESEARCH', 'DALLAS');
INSERT INTO departments (department_number, department_name, office_location) VALUES (30, 'SALES', 'CHICAGO');
INSERT INTO departments (department_number, department_name, office_location) VALUES (40, 'OPERATIONS', 'BOSTON');

INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7369, 'SMITH', 'CLERK', 7902, '1980-12-17', 800, NULL, 20);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7499, 'ALLEN', 'SALESMAN', 7698, '1981-02-20', 1600, 300, 30);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7521, 'WARD', 'SALESMAN', 7698, '1981-02-22',  1250, 500, 30);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7566, 'JONES', 'MANAGER', 7839, '1981-04-02', 2975, NULL, 20);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7654, 'MARTIN', 'SALESMAN', 7698, '1981-09-28', 1250, 1400, 30);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7698, 'BLAKE', 'MANAGER', 7839, '1981-05-01', 2850, NULL, 30);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7782, 'CLARK', 'MANAGER', 7839, '1981-06-09', 2450, NULL, 10);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7788, 'SCOTT', 'ANALYST', 7566, '1987-04-19', 3000, NULL, 20);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7839, 'KING', 'PRESIDENT', NULL, '1981-11-17', 5000, NULL, NULL);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7844, 'TURNER', 'SALESMAN', 7698, '1981-09-08', 1500, 0, 30);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7876, 'ADAMS', 'CLERK', 7788, '1987-05-23', 1100, NULL, 20);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7900, 'JAMES', 'CLERK', 7698, '1981-12-03', 950, NULL, 30);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7902, 'FORD', 'ANALYST', 7566, '1981-12-03', 3000, NULL, 20);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7934, 'MILLER', 'CLERK', 7782, '1982-01-23', 1300, NULL, 10);

COMMIT;

```
1 Find the employee number for employees named MARTIN.
SELECT employees.employee_number
FROM employees
WHERE employee_name = 'MARTIN';
```
```
2 Find the employee(s) with a salary greater than 1500.
SELECT employee_name
FROM employees
WHERE salary > 1500;
```
```
3 List the names of salesmen that earn more than 1300.
SELECT employee_name
FROM employees
WHERE salary > 1300 AND job_title = 'SALESMAN';
```
```
4 List the names of employees that are not salesmen.
SELECT employee_name
FROM employees
WHERE job_title != 'SALESMAN';
```
```
5 List the names of all clerks together with their salary with a deduction of 10%.
UPDATE employees
SET salary = salary-(salary*0.1)
WHERE job_title = 'CLERK';

SELECT employee_name, salary
FROM employees
WHERE job_title = 'CLERK';
```
```
6 Find the name of employees hired before May 1981.
SELECT employee_name
FROM employees
WHERE hire_date < '1981-05-01';
```
```
7 List employees sorted by salary in descending order (i.e. highest salary first).
SELECT employee_name, salary
FROM employees
ORDER BY salary desc;
```
```
8 List departments sorted by location.
SELECT department_name
FROM departments
ORDER BY office_location
```
```
9 Find name of the department located in New York.
SELECT department_name
FROM departments
WHERE office_location = 'New York';
```
```
10 You have proven your worth at the company. Your colleague comes to you trying to remember what''s-his-name. It starts with a J and ends with S. Can you help her?
SELECT employee_name
FROM employees
WHERE employee_name LIKE 'J%S';
```
```
11 Maybe that wasn''t helpful. "Oh yeah, I remember now!" they say and tell you that he is a manager.
SELECT employee_name
FROM employees
WHERE employee_name LIKE 'J%S' AND job_title = 'Manager';
```
```
12 How many employees are there in each department?
SELECT COUNT(*) AS Employees, department_number
FROM employees
GROUP BY department_number;
```

```
1 For the first assignment, take on the hat of a Data Analyst. You''ve been tasked to create a summary of interesting data.
```
```
2 List the number of employees.
SELECT COUNT(*) AS Employees
FROM employees;
```
```
3 List the sum of all salaries (excluding commission which are bonuses added to the base salaries).
SELECT SUM(salary)-SUM(commission) AS SUM
FROM employees;
```
```
4 List the average salary for employees in department 20.
SELECT AVG(salary) AS AVG20
FROM employees
WHERE department_number = 20;
```
```
5 List the unique job titles in the company.
SELECT job_title
FROM employees
GROUP BY job_title;
```
```
6 List the number of employees in each department.
SELECT COUNT(*) AS Employees, department_number
FROM employees
GROUP BY department_number;
```
```
7 List in decreasing order the maximum salary in each department together with the department number.
SELECT max(salary) as MaxSalary, department_number
FROM employees
GROUP BY department_number
ORDER BY max(salary) desc;
```
```
8 List total sum of salary and commission for all employees.
SELECT SUM(salary) AS employeesSalary,  SUM(commission) AS CommisionSUM
FROM employees;
```
```
9 Subquery time! Select the name and salary of employees whose salary is above average: WHERE salary > (SELECT AVG(salary) FROM employees).
SELECT employee_name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees)
```
```
1. Create an INNER JOIN between employees and departments to get the department name for each employee. Show all columns.
SELECT *
FROM employees
INNER JOIN departments departments ON employees.department_number = departments.department_number;
```
```
2. Continue from the last task. Show two columns. The employee_name and their corresponding department_name. Oh, and can you sort them alphabetically (A-Z)?
SELECT employee_name, department_name
FROM employees
INNER JOIN departments departments ON employees.department_number = departments.department_number
ORDER BY employee_name asc;
```
```
3. Now is the time to make a LEFT JOIN. Let''s look at employee_name and department_name only. There is one more person this time who didn''t show in the previous query. Who is it and why?
SELECT employee_name, department_name
FROM employees
LEFT JOIN departments departments ON employees.department_number = departments.department_number
ORDER BY employee_name asc;
Det er King og det er fordi han ikke er en del af nogen department number hvilket er vores foreign key
```
```
4. Consider this query:
SELECT departments.department_name, COUNT(employees.employee_number)
FROM employees
JOIN departments ON departments.department_number = employees.department_number
GROUP BY department_name;
OPERATIONS mangler fordi der er ikke nogen employees som har department nummeret 40
```
```
5. To get the missing department change the previous query to use a RIGHT JOIN.
SELECT departments.department_name, COUNT(employees.employee_number)
FROM employees
RIGHT JOIN departments ON departments.department_number = employees.department_number
GROUP BY department_name;
```
```
6.
SELECT *
Vælger alle rækker i tabeller der er involveret

FROM employees employee
Fra tabellen employees og kalder den employee

JOIN employees manager
Laver en inner join med employees tabellen og kalder den manager
så vi har 2 af den samme tabel kaldt på 2 forskellige måder

ON employee.manager_id = manager.employee_number
siger at den skal link første tabel(employee) manager_id gennem anden tabel(manager) employee_number
dvs at hvis der er et manager_id som er det samme som employee_number vil de to tabeller sætte sig sammen

ORDER BY employee.employee_name;
Sortere dem employee_name men specefik fra employee tabellen
Det gør så at det begge tabeller som er sat sammen kun sorteres efter første tabels navne
så anden tabels navne er i gåsetegn er ikke sorteret
```
```
7. Get two columns: employees and their managers.
NOTE: skrev til dig fik ikke svar så jeg håber det her er det du leder efter
SELECT manager.employee_name AS managerTil, employee.employee_name
FROM employees employee
JOIN employees manager
ON employee.manager_id = manager.employee_number
ORDER BY employee.employee_name;
```
```
8. Use the HAVING keyword (feel free to look it up) to show the departments with more than 3 employees. The as number_of_employees is so that you can reference the value later on in the query:
SELECT employees.department_number, COUNT(employees.department_number) as number_of_employees
FROM employees
GROUP BY department_number
HAVING 3 < number_of_employees;
```
```
1. Create a new table called  leaders and insert rows into it.
CREATE TABLE leaders (
                         leader_number INT,
                         leader_name VARCHAR(30),
                         PRIMARY KEY (leader_number)
);

INSERT INTO leaders (leader_number, leader_name) VALUES (1, 'BLAKE');
INSERT INTO leaders (leader_number, leader_name) VALUES (2, 'JONES');
INSERT INTO leaders (leader_number, leader_name) VALUES (3, 'CLARK');
INSERT INTO leaders (leader_number, leader_name) VALUES (4, 'KING');
```
```
2. Create a new table called employees_leaders that should link the employees and leaders tables. This is called a join table. It will enable you to create a many-to-many relationship between employees and leaders (a leader can manage multiple employees and an employee can have multiple leaders). Try to figure it out yourself, otherwise here is the solution:
CREATE TABLE employees_leaders (
                                   employee_number INT,
                                   leader_number INT,
                                   PRIMARY KEY (employee_number, leader_number),
                                   FOREIGN KEY (employee_number) REFERENCES employees(employee_number),
                                   FOREIGN KEY (leader_number) REFERENCES leaders(leader_number)
);
```
```
3. Create rows in employees_leaders that link employees to their respective leaders.
INSERT INTO employees_leaders (employee_number, leader_number) VALUES (7499, 1);
INSERT INTO employees_leaders (employee_number, leader_number) VALUES (7521, 1);
INSERT INTO employees_leaders (employee_number, leader_number) VALUES (7654, 1);
INSERT INTO employees_leaders (employee_number, leader_number) VALUES (7844, 1);
INSERT INTO employees_leaders (employee_number, leader_number) VALUES (7900, 1);
INSERT INTO employees_leaders (employee_number, leader_number) VALUES (7369, 2);
INSERT INTO employees_leaders (employee_number, leader_number) VALUES (7788, 2);
INSERT INTO employees_leaders (employee_number, leader_number) VALUES (7902, 2);
INSERT INTO employees_leaders (employee_number, leader_number) VALUES (7876, 2);
INSERT INTO employees_leaders (employee_number, leader_number) VALUES (7934, 3);
INSERT INTO employees_leaders (employee_number, leader_number) VALUES (7566, 4);
INSERT INTO employees_leaders (employee_number, leader_number) VALUES (7698, 4);
INSERT INTO employees_leaders (employee_number, leader_number) VALUES (7782, 4);
```
```
4. Create a many-to-many query between employees and leaders
SELECT employees.employee_name, leaders.leader_name
FROM employees
JOIN employees_leaders
ON employees.employee_number = employees_leaders.employee_number
JOIN leaders
ON employees_leaders.leader_number = leaders.leader_number
ORDER BY employees.employee_name, leaders.leader_name;
```

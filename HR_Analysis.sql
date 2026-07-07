CREATE DATABASE HR_ANALYTICS;
USE HR_ANALYTICS;

select * from employees;

select count(*) from employees
where Attrition = 'Yes';

/*"The HR manager wants a first look at the employee database. Write a query to display
all details of the first 10 employees as they appear in the table."*/

select * from employees
limit 10;

/*"The HR team only needs a quick employee directory. Write a query to display each employee's
EmployeeNumber, Age, Gender, Department,and JobRole — nothing else."*/

select EmployeeNumber, Age, Gender, Department, JobRole
from employees;

/*"The management wants to identify employees who are at risk of leaving. Write a query
to fetch all details of employees whose Attrition is 'Yes'."*/

select * from employees
where Attrition = 'Yes';

/*"The Sales department manager wants to see female employees in their department who are also
working overtime. Write a query to fetch all details of employees where Department is 'Sales',
Gender is 'Female', and OverTime is 'Yes'."*/

SELECT * FROM employees
WHERE Department = 'Sales'
AND Gender = 'Female'
AND OverTime = 'Yes';

/*"The HR team wants to review employees who may be financially stressed. Write a query to
fetch EmployeeNumber, JobRole, MonthlyIncome, and Department of employees whose MonthlyIncome
is less than 3000 OR who have worked at more than 5 companies before (NumCompaniesWorked)."*/

select EmployeeNumber, JobRole, MonthlyIncome, Department
from employees
where MonthlyIncome < 3000 OR NumCompaniesWorked > 5;

/*"The compensation team wants to see a salary leaderboard. Write a query to display EmployeeNumber,
JobRole, Department, and MonthlyIncome of all employees — sorted from the highest paid to the lowest paid."*/

select EmployeeNumber, JobRole, Department, MonthlyIncome
from employees
order by MonthlyIncome desc;

/*"The HR team wants a sorted employee report by department. Write a query to display EmployeeNumber,
Department, JobRole, and MonthlyIncome — sorted first by Department name alphabetically (A→Z),
and within each department, by MonthlyIncome from highest to lowest."*/

select EmployeeNumber, Department, JobRole, MonthlyIncome
from employees
order by Department asc , MonthlyIncome desc;

/*"A new analyst just joined and wants to know what unique job roles exist in the company.
Write a query to display all distinct JobRole values present in the employee table."*/

select Distinct (JobRole)
from employees;

/*"The finance team wants a high-level salary summary report. Write a query to find the total,
average, minimum, and maximum MonthlyIncome across all employees — all in a single query."*/

select Round(avg(MonthlyIncome) ,1) as Average_Income,
min(MonthlyIncome) as Minimum_Income,
max(MonthlyIncome) as Maximum_Income,
sum(MonthlyIncome) as Total_Income
from employees;

/*The HR director wants a department-wise headcount report. Write a query to display each
Department and the total number of employees in that department — sorted by employee
count from highest to lowest."*/

select Department, count(*) as Employees
from employees
group by Department
order by Employees desc;

/*"The compensation team wants deeper insight per department. Write a query to display each
Department along with the average, minimum, and maximum MonthlyIncome in that department
— rounded to 2 decimal places where applicable."*/

select Department,
round(avg(MonthlyIncome),2) as Avg_Monthly_Income,
round(Min(MonthlyIncome),2) as Min_Monthly_Income,
round(max(MonthlyIncome),2) as Max_Monthly_Income
from employees
group by Department;

/*"The HR director only wants to see departments where the average MonthlyIncome exceeds 6500.
Write a query to display Department and the average MonthlyIncome for only those
departments meeting this condition."*/

select Department, avg(MonthlyIncome) as Avg_Income
from employees
group by Department
having Avg_income > 6500;

/*"The HR director wants to find job roles that are common across the company — specifically,
only those job roles held by more than 100 employees. Write a query to display JobRole
and the number of employees in that role, but only for roles meeting this criterion."*/

select JobRole, count(*) as Emp
from employees
group by JobRole
having Emp > 100;

/*"The HR director wants to dig deeper: among employees who are working overtime
(OverTime = 'Yes'), find departments where the average MonthlyIncome is less
than 5000. Display Department and the average income."*/

select Department, avg(MonthlyIncome) as Avg_Income
from employees
where OverTime = 'Yes'
group by Department
having Avg_Income < 5000;

/*"The HR team wants to categorize employees into age groups for a demographic report. Write a query
to display EmployeeNumber, Age, and a new column called AgeGroup that labels employees as:
'Young' if Age is less than 30
'Mid-Career' if Age is between 30 and 45 (inclusive)
'Senior' if Age is greater than 45"*/

select EmployeeNumber, Age,
case
	when Age < 30 then 'Young'
    when Age between 30 and 45 then 'Mid_Career'
    else 'Senior'
end as AgeGroup
from employees;

/*"The HR director wants a summary table showing how many employees fall into each WorkLifeBalance
rating category, with friendly labels instead of raw numbers. The WorkLifeBalance
column has values 1, 2, 3, 4 meaning:
1 → 'Bad'
2 → 'Good'
3 → 'Better'
4 → 'Best'
Write a query to display each label and the count of employees with that rating, sorted by count
from highest to lowest."*/

select WorkLifeBalance,count(*) as Emp,
	case
    when WorkLifeBalance = 1 then 'Bad'
    when WorkLifeBalance = 2 then 'Good'
    when WorkLifeBalance = 3 then 'Better'
    when WorkLifeBalance = 4 then 'Best'
    end as Rating
    from employees
    group by WorkLifeBalance
order by Emp desc ;
    
/*"The compensation team wants to find high earners. Write a query to display EmployeeNumber,
JobRole, and MonthlyIncome of all employees who earn more than the average MonthlyIncome
of the entire company."*/

select EmployeeNumber, JobRole, MonthlyIncome
from employees
where MonthlyIncome >(
	select avg(MonthlyIncome)
    from employees)
    order by MonthlyIncome desc;

/*"The HR director wants to identify employees who work in the same job roles as those who
have left the company (Attrition = 'Yes'). Write a query to display EmployeeNumber,
JobRole, and Attrition for all employees (both stayed and left) whose JobRole
matches any job role where at least one person has left."*/

select EmployeeNumber, JobRole, Attrition
from employees
where JobRole in (
SELECT DISTINCT JobRole FROM employees
WHERE Attrition = 'Yes');

/*"The HR director wants to compare each employee's salary to the company-wide average.
Write a query to display EmployeeNumber, JobRole, MonthlyIncome, and a new column
called CompanyAvgIncome that shows the overall average MonthlyIncome
(same value repeated for every row)."*/

select EmployeeNumber, JobRole, MonthlyIncome,
	(SELECT AVG(MonthlyIncome) from employees)
    as CompanyAvgIncome from employees;


# Create Table for Join
Create table department_budget(
	Department varchar(50),
    Annual_Budget int
    );

INSERT INTO department_budget (Department, Annual_Budget)
VALUES 
    ('Sales', 5000000),
    ('Research & Development', 8000000),
    ('Human Resources', 1500000);
    
    
select * from department_budget;

/*"The finance team wants to see employee salary details alongside their department's annual budget.
Write a query to display EmployeeNumber, JobRole, Department, MonthlyIncome (from employees),
and AnnualBudget (from department_budget) — only for employees whose department
has a matching budget entry."*/

select EmployeeNumber,JobRole, employees.Department,MonthlyIncome, Annual_Budget
from employees
inner join
department_budget
on employees.Department = department_budget.Department;

/*"The HR director wants to see all employees, regardless of whether their department has a
budget entry or not. Write a query to display EmployeeNumber, JobRole, employees.Department,
MonthlyIncome, and Annual_Budget — using a JOIN that keeps every employee row, even if
there's no matching department in department_budget."*/

select EmployeeNumber,
JobRole, employees.Department,
MonthlyIncome, Annual_Budget
from employees
left join
department_budget
on employees.Department = department_budget.Department;

/*"The finance team wants to compare each department's total monthly payroll
(sum of all employees' MonthlyIncome) against its AnnualBudget. Write a query to
display Department, the total MonthlyIncome (summed across all employees in that department),
and the Annual_Budget — using a JOIN between the two tables."*/

select employees.Department,sum(MonthlyIncome) as Total_Monthly_Income, Annual_Budget
from employees
inner join
department_budget
on employees.Department = department_budget.Department
group by employees.Department, Annual_Budget;

/*"The HR director is curious about pairs of employees who share the exact same JobRole and Department
(potential team peers), but are different individuals. Write a query to display pairs of
EmployeeNumbers (e1.EmployeeNumber and e2.EmployeeNumber) along with their shared
JobRole, where both belong to the same JobRole and Department, but have
different EmployeeNumbers — to avoid matching an employee with themselves."*/

SELECT e1.EmployeeNumber, e2.EmployeeNumber, e1.JobRole
FROM employees e1
JOIN employees e2
ON e1.JobRole = e2.JobRole
AND e1.Department = e2.Department
AND e1.EmployeeNumber <> e2.EmployeeNumber; 

/*"As a final capstone query, the CFO wants a complete department-level financial health report.
Write a query that joins employees and department_budget to display: Department, total
MonthlyIncome (payroll), Annual_Budget, and a calculated column BudgetUtilizationPercent
showing what percentage of the annual budget the yearly payroll (monthly payroll × 12)
consumes. Only include departments where this utilization exceeds 50%."*/

select employees.Department, sum(MonthlyIncome) as Total_M_Income, Annual_Budget,
(SUM(MonthlyIncome) * 12 / Annual_Budget) * 100 AS BudgetUtilizationPercent
from employees
join department_budget
on employees.Department = department_budget.department
group by employees.Department, Annual_Budget
having ((SUM(MonthlyIncome) * 12 / Annual_Budget) * 100) > 50;

select * from employees;




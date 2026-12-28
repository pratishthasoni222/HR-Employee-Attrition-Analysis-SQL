
--  Find average monthly income of employees who stayed

select round(avg(h2.monthlyIncome),2) as avg_income 
from hr_2 as h2 inner join hr_1 as h1 on
h1.employeenumber = h2.employee_id
where h1.attrition = "No";
-- overall avg working year
select round(avg(totalworkingyears),2) as avg_working_years 
from hr_2;

-- average total working years by department

select h1.Department, round(avg(h2.totalworkingyears),2) as avg_working_years 
from hr_1 as h1 inner join hr_2 as h2 on h1.EmployeeNumber = h2.Employee_ID
group by h1.Department;

-- avg total working years by job role

select h1.jobrole, round(avg(h2.totalworkingyears),2) as avg_working_years 
from hr_1 as h1 inner join hr_2 as h2 on h1.EmployeeNumber = h2.Employee_ID
group by h1.jobrole;

-- department has highest avg experience

select h1.department, round(avg(h2.totalworkingyears),2) as avg_experience
from hr_1 as h1 inner join hr_2 as h2 on
h1.EmployeeNumber = h2.Employee_ID 
group by department
order by avg_experience desc limit 1;

-- avg years at the comapny by department

select h1.department, round(avg(yearsatcompany),2) as avg_workingyears
from hr_1 as h1 inner join hr_2 as h2 on 
h1.EmployeeNumber = h2.Employee_ID
group by department;

-- rank departments by avg working year

select h1.department, round(avg(h2.totalworkingyears),3) as avg_workingyears,
dense_rank() over(order by avg(h2.TotalWorkingYears) desc) as avg_rank from
hr_1 as h1 inner join hr_2 as h2 on h1.EmployeeNumber = h2.Employee_ID
group by department;

--  employees whose total working experience exceeds their department average

select a.employeenumber, a.totalworkingyears, a.department, b.avg_exp 
from vw_hr_master as a inner join (select department, avg(totalworkingyears) as avg_exp
from vw_hr_master group by department) as b 
on a.department = b.department
where a.totalworkingyears > avg_exp;

--  attrition rate by working experience group

select 
case
when totalworkingyears < 5 then "below 5 years"
when totalworkingyears < 10 then "5_9 years"
when totalworkingyears < 20 then "10_19 years"
else "20 and above"
end as experience_group,
count(*) as Total_employees,
sum(attrition = "yes") as employees_left,
round(sum(attrition = "yes") /count(*) * 100, 2) as attrition_rate
from vw_hr_master group by experience_group;

-- Compare monthly income with previous employee's income within each department

with incomecomparison as(
select employeenumber, department, monthlyincome,
lag(monthlyincome) over(partition by department order by monthlyincome, employeenumber)
as previous_income from vw_hr_master)
select *, monthlyincome - previous_income  from 
incomecomparison;



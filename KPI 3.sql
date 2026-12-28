-- overall avg work-life balance

select round(avg(worklifebalance),2) as
 avg_worklife_balance from
hr_2;

-- Number of employees in each work-life balance rating

select worklifebalance, count(*) as Total_employees
from hr_2 group by WorkLifeBalance 
order by worklifebalance desc;

-- percentage of each rating within each job role

select jobrole, round(sum(performancerating) / (select sum(performancerating)
from vw_hr_master),2) * 100 as 
percent_contribution from vw_hr_master 
group by jobrole order by percent_contribution desc;

--  average work-life balance rating by department

select h1.department, round(avg(h2.worklifebalance),2) as avg_worklifebalance from
hr_1 as h1 inner join hr_2 as h2 on
h1.EmployeeNumber = h2.Employee_ID
group by department;  

-- job role with lowest average work-life balance

select jobrole, round(avg(worklifebalance),2) as avg_worklifebalance
from vw_hr_master group by jobrole
 order by  avg_worklifebalance asc limit 1;

-- Attrition rate by work-life balance rating

select worklifebalance, 
count(*) as Total_employees,
sum(attrition = "Yes") as employees_left,
round(sum(attrition = "Yes") / count(*) * 100, 2)
as attrtion_rate from vw_hr_master group by worklifebalance
order by worklifebalance desc;

-- avg job satisfaction by department

select department, round(avg(jobsatisfaction),2)
as avg_jobsatisfaction from 
hr_1 group by department;

-- Attrition rate by department and gender

select department, gender, 
count(*) as Total_employees,
sum(attrition = "Yes") as employees_left,
round(sum(attrition = "Yes") / count(*) * 100, 2)
as attrtion_rate from hr_1 
group by department, gender;











-- Average years since last promotion

select round(avg(yearssincelastpromotion),2)
as avg_yearssincelastpromotion from
hr_2;

-- Department-wise average years since promotion

select h1.department, round(avg(h2.yearssincelastpromotion),2) as
avg_yearssincelastpromotion from hr_1 as h1
inner join hr_2 as h2 on
h1.EmployeeNumber = h2.Employee_ID
group by h1.department;

-- Create promotion groups

select employee_ID, yearssincelastpromotion,
case 
when yearssincelastpromotion = 0 then "0 years"
when yearssincelastpromotion <= 3 then "1-3 years"
when yearssincelastpromotion <= 5 then "4-5 years"
else "above 5 years"
end as Promotion_group
from hr_2;

-- Calculate attrition rate for each promotion group.

select 
case 
when yearssincelastpromotion = 0 then "0 years"
when yearssincelastpromotion <= 3 then "1-3 years"
when yearssincelastpromotion <= 5 then "4-5 years"
else "above 5 years"
end as Promotion_group,
count(*) as Total_employees,
sum(attrition = 'Yes') as employees_left,
round(sum(attrition = 'Yes') / count(*) * 100 , 2)
as attrition_rate
from vw_hr_master
group by promotion_group;

-- Find attrition rate for employees without promotion for more than five years.

select count(*) as total_employees,
round(sum(attrition = 'Yes') / nullif(count(*),0) * 100 , 2) 
as attrition_rate
from vw_hr_master
where yearssincelastpromotion > 5;

-- Calculate each department's percentage contribution to total employees using a window function.

SELECT department,
round( 100.0 * COUNT(*) / SUM(COUNT(*)) OVER (),
           2
       ) AS Employee_Percentage
       from vw_hr_master 
       group by department;

-- Combine two filtered employee result sets using UNION 

select employeenumber, department, monthlyincome, totalworkingyears
from vw_hr_master 
where monthlyincome > 10000
union
select employeenumber, department, monthlyincome, totalworkingyears
from vw_hr_master
where totalworkingyears > 10;





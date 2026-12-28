-- employee's education and their jobrole

select educationfield, jobrole, count(*)
as total_employees from vw_hr_master
 group by educationfield, jobrole;
 
 SELECT 
    count(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) 
        AS Employees_Left,
    ROUND(AVG(MonthlyIncome), 2) AS Avg_Monthly_Income,
    ROUND(AVG(HourlyRate), 2) AS Avg_Hourly_Rate,
    ROUND(AVG(PerformanceRating), 2) AS Avg_Performance
FROM vw_hr_master;

-- How many high-performing employees are leaving each department

select department, count(*) as
High_performer_left from vw_hr_master
where performancerating >= 4
and attrition = 'Yes'
group by department
order by High_performer_left desc;

-- Are high-performing employees also satisfied with their jobs

select PerformanceRating,
round(avg(jobsatisfaction),2) as avg_jonsatisfaction
from vw_hr_master group by PerformanceRating
order by PerformanceRating desc;

-- How do average income and performance compare across genders within departments? 

 SELECT Department,
       Gender,
       COUNT(*) AS Total_Employees,
       ROUND(AVG(MonthlyIncome), 2) AS Avg_Income,
       ROUND(AVG(PerformanceRating), 2) AS Avg_Performance
FROM vw_hr_master
GROUP BY Department, Gender
ORDER BY Department, Gender;



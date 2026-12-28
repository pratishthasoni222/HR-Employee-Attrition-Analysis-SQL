use hr_analytic;

#1. find the overall average hourly rate.
SELECT ROUND(AVG(HourlyRate), 2) AS avg_hourly_rate FROM hr_1;


#2.find the averge hourly rate of male research scientists.
SELECT ROUND(AVG(HourlyRate), 2) AS avg_hourly_rate FROM hr_1
WHERE Gender = 'Male' AND JobRole = 'Research Scientist';

#3.find the average hourly rate of female research scientists.
SELECT ROUND(AVG(HourlyRate), 2) AS avg_hourly_rate FROM hr_1
WHERE Gender = 'Female' AND JobRole = 'Research Scientist';



#4.find the average hourly rate of each department.
SELECT Department, ROUND(AVG(HourlyRate), 2) AS avg_hourly_rate
FROM hr_1 GROUP BY Department;

#5.find the average hourly rate of eachjob role.
SELECT JobRole, ROUND(AVG(HourlyRate), 2) AS avg_hourly_rate
FROM hr_1 GROUP BY JobRole;

#6.find the top five job roles by average hourly rate.
SELECT JobRole, ROUND(AVG(HourlyRate), 2) AS avg_hourly_rate
FROM hr_1 GROUP BY JobRole
ORDER BY AVG(HourlyRate) DESC
LIMIT 5;


#7.find employees whose hourly rate exceeds the overall average using a subquery.
SELECT EmployeeNumber, Department, JobRole, HourlyRate
FROM hr_1
WHERE HourlyRate > (SELECT AVG(HourlyRate) FROM hr_1)
ORDER BY HourlyRate DESC;

#8.create a stored procedure accepting gender and job role that return the average hourly rate.
DROP PROCEDURE IF EXISTS GetAvgHourlyRate;
DELIMITER //
CREATE PROCEDURE GetAvgHourlyRate(IN p_gender VARCHAR(10), IN p_jobrole VARCHAR(50))
BEGIN
    SELECT ROUND(AVG(HourlyRate), 2) AS avg_hourly_rate
    FROM hr_1
    WHERE Gender = p_gender AND JobRole = p_jobrole;
END //
DELIMITER ;
CALL GetAvgHourlyRate('Male', 'Research Scientist');



show columns from hr2;


# 👥 HR Employee Attrition & Workforce Analysis

![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/Advanced_SQL-336791?style=for-the-badge&logo=postgresql&logoColor=white)
![HR Analytics](https://img.shields.io/badge/HR_Analytics-Project-blue?style=for-the-badge)

## 📌 Project Overview

This project focuses on analyzing employee attrition and workforce characteristics using MySQL.

The analysis explores employee turnover, compensation, work experience, work-life balance, departmental performance and promotion patterns.

The project combines two HR datasets and applies SQL techniques to transform employee data into meaningful business insights that can support HR decision-making.

## 🎯 Business Objectives

- Analyze employee attrition across departments.
- Understand the relationship between income and attrition.
- Compare hourly rates across employee groups.
- Evaluate employee work experience.
- Analyze work-life balance across job roles.
- Examine the relationship between promotions and attrition.
- Identify potential workforce retention opportunities.

## 🛠️ Tools and Technologies

| Tool | Purpose |
|------|---------|
| MySQL | Data analysis and querying |
| MySQL Workbench | SQL development |
| CSV | Source datasets |
| SQL Views | Reusable analytical datasets |
| Stored Procedures | Parameterized business analysis |

## 📂 Dataset Information

The project uses two HR datasets containing 50,000 employee records each.

### HR_1

Contains employee demographic and organizational information.

- EmployeeNumber
- Age
- Gender
- Department
- JobRole
- Attrition
- HourlyRate
- JobSatisfaction
- Education
- BusinessTravel
- DistanceFromHome

### HR_2

Contains employee compensation, experience and performance information.

- Employee_ID
- MonthlyIncome
- TotalWorkingYears
- PerformanceRating
- WorkLifeBalance
- YearsAtCompany
- YearsSinceLastPromotion
- TrainingTimesLastYear
- OverTime
- PercentSalaryHike

### Dataset Relationship

Both datasets are joined using:

```sql
HR_1.EmployeeNumber = HR_2.Employee_ID
```

## 🔄 Project Workflow

1. Import HR datasets into MySQL.
2. Inspect table structures and validate records.
3. Join the two datasets using employee identifiers.
4. Create a master analytical view.
5. Perform exploratory data analysis.
6. Calculate HR KPIs.
7. Implement advanced SQL queries.
8. Create reusable views and stored procedures.
9. Generate business insights and recommendations.

## 📊 Key Performance Indicators

### KPI 1: Hourly Rate Analysis

Compares average hourly rates across departments, job roles and gender groups, including male and female research scientists.

### KPI 2: Working Years Analysis

Analyzes average total working experience and years at the company across departments and job roles.

### KPI 3: Job Role vs Work-Life Balance

Evaluates work-life balance ratings across job roles and examines their relationship with attrition.

### KPI 4: Promotion vs Attrition

Analyzes employee attrition based on years since the last promotion.

## 🔍 Advanced SQL Concepts Used

- Aggregate Functions
- GROUP BY and HAVING
- INNER JOIN
- Subqueries
- CASE WHEN
- Common Table Expressions (CTEs)
- Window Functions
- DENSE_RANK
- LAG
- UNION
- Views
- Stored Procedures

## 🗂️ SQL Views

### Master HR View

The `vw_hr_master` view combines employee information from HR_1 and HR_2 to simplify analytical queries.

### Promotional Attrition View

A reusable view for analyzing promotion-related employee attrition patterns.

## ⚙️ Stored Procedures

Stored procedures are used to make repeated HR analysis more efficient.

### GetAvgHourlyRate

Accepts gender and job role as input parameters and returns the average hourly rate.

```sql
CALL GetAvgHourlyRate('Male', 'Research Scientist');
```

### Work-Life Balance Distribution

A stored procedure for analyzing employee work-life balance distribution.

## 📈 Overall Business Analysis

Additional analysis includes:

- Department-wise employee distribution.
- High-performing employees who left the organization.
- Job satisfaction by performance rating.
- Income and performance comparison across gender and department.
- Attrition by experience group.
- Education field and job role distribution.
- Department contribution to total employees.

## 💡 Key Findings

Based on the joined employee datasets:

- Research & Development has the highest department attrition rate at approximately 51.21%.
- Hardware has the lowest department attrition rate at approximately 49.44%.
- Software has the highest average total working experience at approximately 20.65 years.
- Male Research Scientists have an average hourly rate of approximately 114.45.
- Sales Executives have the lowest average work-life balance rating among the analyzed job roles, at approximately 2.47.

## 💼 Business Recommendations

- Investigate retention challenges in departments with higher attrition rates.
- Review compensation patterns across employee groups.
- Evaluate career development and promotion opportunities.
- Monitor work-life balance across job roles.
- Conduct employee feedback surveys to understand turnover reasons.
- Develop targeted employee retention strategies.

These recommendations are based on descriptive analysis and require further investigation before implementation.

## 📁 Project Structure

```text
HR-Employee-Attrition-Analysis-SQL/
│
├── README.md
├── HR_1.csv
├── HR_2.csv
├── Database_Setup.sql
├── KPI_1.sql
├── KPI_2.sql
├── KPI_3.sql
├── KPI_4.sql
├── Overall_Analysis.sql
├── Views.sql
├── Stored_Procedures.sql
```

## 🚀 How to Run the Project

1. Install MySQL Server and MySQL Workbench.
2. Download or clone this repository.
3. Create the HR_Analytics database.
4. Import HR_1.csv and HR_2.csv.
5. Execute the database setup script.
6. Create the master HR view.
7. Execute the stored procedure definitions.
8. Run the KPI analysis files.
9. Explore the overall business analysis.

## 🧠 Skills Demonstrated

- HR Analytics
- Employee Attrition Analysis
- Data Exploration
- Data Integration
- Advanced SQL
- Business Intelligence
- Window Functions
- Database Views
- Stored Procedures
- Business Insight Generation

## 📝 Conclusion

This project demonstrates how SQL can be used to analyze workforce characteristics and employee attrition patterns.

By combining multiple datasets and applying advanced analytical techniques, the project provides insights that can support workforce planning, employee retention and HR decision-making.

## 👩‍💻 Author

**Pratishtha Soni**

Aspiring Data Analyst

SQL | Power BI | Excel | Tableau | Python

[GitHub Profile](https://github.com/pratishthasoni222)

---

⭐ If you found this project useful, consider giving it a star.

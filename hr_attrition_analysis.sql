
-- HR Attrition Analysis - SQL Queries
-- Dataset: IBM HR Analytics (1,470 employees)

-- Q1: Overall Attrition Rate
SELECT 
    COUNT(*) AS Total_Employees,
    SUM(Attrition_Flag) AS Attrition_Count,
    ROUND(SUM(Attrition_Flag) * 100.0 / COUNT(*), 2) AS Attrition_Rate_Pct
FROM hr_employees;

-- Q2: Attrition by Department
SELECT 
    Department,
    COUNT(*) AS Total_Employees,
    SUM(Attrition_Flag) AS Attrition_Count,
    ROUND(SUM(Attrition_Flag) * 100.0 / COUNT(*), 2) AS Attrition_Rate_Pct
FROM hr_employees
GROUP BY Department
ORDER BY Attrition_Rate_Pct DESC;

-- Q3: Top 5 Highest Risk Job Roles
SELECT 
    JobRole,
    COUNT(*) AS Total_Employees,
    SUM(Attrition_Flag) AS Attrition_Count,
    ROUND(SUM(Attrition_Flag) * 100.0 / COUNT(*), 2) AS Attrition_Rate_Pct
FROM hr_employees
GROUP BY JobRole
ORDER BY Attrition_Rate_Pct DESC
LIMIT 5;

-- Q4: Salary Comparison - Employees who Left vs Stayed
SELECT 
    Attrition,
    ROUND(AVG(MonthlyIncome), 2) AS Avg_Monthly_Income,
    ROUND(MIN(MonthlyIncome), 2) AS Min_Income,
    ROUND(MAX(MonthlyIncome), 2) AS Max_Income
FROM hr_employees
GROUP BY Attrition;

-- Q5: Overtime Impact on Attrition
SELECT 
    OverTime,
    COUNT(*) AS Total_Employees,
    SUM(Attrition_Flag) AS Attrition_Count,
    ROUND(SUM(Attrition_Flag) * 100.0 / COUNT(*), 2) AS Attrition_Rate_Pct
FROM hr_employees
GROUP BY OverTime
ORDER BY Attrition_Rate_Pct DESC;

-- Q6: Attrition by Age Group
SELECT 
    AgeGroup,
    COUNT(*) AS Total_Employees,
    SUM(Attrition_Flag) AS Attrition_Count,
    ROUND(SUM(Attrition_Flag) * 100.0 / COUNT(*), 2) AS Attrition_Rate_Pct
FROM hr_employees
GROUP BY AgeGroup
ORDER BY Attrition_Rate_Pct DESC;

-- Q7: High Risk Employee Profiles (>30% attrition rate)
SELECT 
    JobRole,
    Department,
    OverTime,
    ROUND(AVG(MonthlyIncome), 2) AS Avg_Income,
    ROUND(AVG(YearsAtCompany), 2) AS Avg_Tenure,
    COUNT(*) AS Total,
    SUM(Attrition_Flag) AS Attrition_Count,
    ROUND(SUM(Attrition_Flag) * 100.0 / COUNT(*), 2) AS Attrition_Rate_Pct
FROM hr_employees
GROUP BY JobRole, Department, OverTime
HAVING Attrition_Rate_Pct > 30
ORDER BY Attrition_Rate_Pct DESC;

-- Q8: Tenure Comparison - Left vs Stayed
SELECT 
    Attrition,
    ROUND(AVG(YearsAtCompany), 2) AS Avg_Years_At_Company,
    ROUND(AVG(TotalWorkingYears), 2) AS Avg_Total_Experience,
    ROUND(AVG(YearsSinceLastPromotion), 2) AS Avg_Years_Since_Promotion
FROM hr_employees
GROUP BY Attrition;

-- Q9: Attrition by Job Satisfaction
SELECT 
    JobSatisfactionLabel,
    COUNT(*) AS Total_Employees,
    SUM(Attrition_Flag) AS Attrition_Count,
    ROUND(SUM(Attrition_Flag) * 100.0 / COUNT(*), 2) AS Attrition_Rate_Pct
FROM hr_employees
GROUP BY JobSatisfactionLabel
ORDER BY Attrition_Rate_Pct DESC;

-- Q10: Department + Overtime Combined Risk
SELECT 
    Department,
    OverTime,
    COUNT(*) AS Total_Employees,
    SUM(Attrition_Flag) AS Attrition_Count,
    ROUND(SUM(Attrition_Flag) * 100.0 / COUNT(*), 2) AS Attrition_Rate_Pct
FROM hr_employees
GROUP BY Department, OverTime
ORDER BY Attrition_Rate_Pct DESC;

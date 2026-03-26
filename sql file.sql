CREATE DATABASE hr_project;
USE hr_project;
SELECT * FROM employees LIMIT 10;
SELECT 
SUM(CASE WHEN Age IS NULL THEN 1 ELSE 0 END) as Age_nulls,
SUM(CASE WHEN JobRole IS NULL THEN 1 ELSE 0 END) AS JobRole_nulls,
SUM(CASE WHEN MonthlyIncome IS NULL THEN 1 ELSE 0 END) AS Income_nulls
FROM employees;

ALTER TABLE employees CHANGE COLUMN `ï»¿Age` Age INT;
DESCRIBE employees;

SELECT EmployeeNumber, COUNT(*)
FROM employees
GROUP BY EmployeeNumber
HAVING COUNT(*) > 1;

SET SQL_SAFE_UPDATES = 0;

UPDATE employees
SET Attrition = LOWER(Attrition);

SET SQL_SAFE_UPDATES = 1; -- Turn it back on when you're done!

SELECT DISTINCT Attrition FROM employees;

SELECT COUNT(*) AS total_employees FROM employees;

SELECT Attrition, COUNT(*) 
FROM employees
GROUP BY Attrition;

SELECT 
    ROUND(
        SUM(CASE WHEN Attrition = 'yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 
        2
    ) AS attrition_rate
FROM employees;

SELECT Department, COUNT(*) AS attrition_count
FROM employees
WHERE Attrition = 'yes'
GROUP BY Department
ORDER BY attrition_count DESC;

SELECT 
    CASE 
        WHEN MonthlyIncome < 3000 THEN 'Low Salary'
        WHEN MonthlyIncome BETWEEN 3000 AND 7000 THEN 'Medium Salary'
        ELSE 'High Salary'
    END AS salary_group,
    COUNT(*) 
FROM employees
WHERE Attrition = 'yes'
GROUP BY salary_group;

SELECT OverTime, COUNT(*) 
FROM employees
WHERE Attrition = 'yes'
GROUP BY OverTime;

SELECT YearsAtCompany, COUNT(*) 
FROM employees
WHERE Attrition = 'yes'
GROUP BY YearsAtCompany
ORDER BY YearsAtCompany;

CREATE VIEW attrition_dashboard AS
SELECT 
    Department,
    COUNT(*) AS attrition_count
FROM employees
WHERE Attrition = 'yes'
GROUP BY Department;


SELECT 
    COUNT(*) AS total_employees,
    SUM(Attrition) AS total_left,
    ROUND(SUM(Attrition) * 100.0 / COUNT(*), 2) AS attrition_rate_percent
FROM employee_attrition;
SELECT 
    Department,
    COUNT(*) AS total_employees,
    SUM(Attrition) AS employees_left,
    ROUND(SUM(Attrition) * 100.0 / COUNT(*), 2) AS attrition_rate_percent
FROM employee_attrition
GROUP BY Department
ORDER BY attrition_rate_percent DESC;
SELECT 
    OverTime,
    COUNT(*) AS total_employees,
    SUM(Attrition) AS employees_left,
    ROUND(SUM(Attrition) * 100.0 / COUNT(*), 2) AS attrition_rate_percent
FROM employee_attrition
GROUP BY OverTime
ORDER BY attrition_rate_percent DESC;
SELECT 
    CASE WHEN Attrition = 1 THEN 'Left' ELSE 'Stayed' END AS employee_status,
    ROUND(AVG(MonthlyIncome), 2) AS avg_monthly_income,
    ROUND(MIN(MonthlyIncome), 2) AS min_income,
    ROUND(MAX(MonthlyIncome), 2) AS max_income
FROM employee_attrition
GROUP BY Attrition;
SELECT 
    JobRole,
    COUNT(*) AS total_employees,
    SUM(Attrition) AS employees_left,
    ROUND(SUM(Attrition) * 100.0 / COUNT(*), 2) AS attrition_rate_percent
FROM employee_attrition
GROUP BY JobRole
ORDER BY attrition_rate_percent DESC;
SELECT 
    WorkLifeBalance,
    CASE 
        WHEN WorkLifeBalance = 1 THEN 'Bad'
        WHEN WorkLifeBalance = 2 THEN 'Good'
        WHEN WorkLifeBalance = 3 THEN 'Better'
        WHEN WorkLifeBalance = 4 THEN 'Best'
    END AS balance_label,
    COUNT(*) AS total_employees,
    SUM(Attrition) AS employees_left,
    ROUND(SUM(Attrition) * 100.0 / COUNT(*), 2) AS attrition_rate_percent
FROM employee_attrition
GROUP BY WorkLifeBalance
ORDER BY attrition_rate_percent DESC;
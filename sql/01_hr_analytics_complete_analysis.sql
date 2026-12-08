
USE hr_analytics;

-- 1. Overall Employee Attrition
SELECT
    COUNT(*) AS total_employees,
    SUM(Attrition = 'Yes') AS employees_left,
    SUM(Attrition = 'No') AS employees_stayed,
    ROUND(100.0 * SUM(Attrition = 'Yes') / COUNT(*), 2)
        AS attrition_rate
FROM `wa_fn-usec_-hr-employee-attrition`;


-- 2. Department-wise Attrition
SELECT
    Department,
    COUNT(*) AS total_employees,
    SUM(Attrition = 'Yes') AS employees_left,
    ROUND(100.0 * SUM(Attrition = 'Yes') / COUNT(*), 2)
        AS attrition_rate
FROM `wa_fn-usec_-hr-employee-attrition`
GROUP BY Department
ORDER BY attrition_rate DESC;


-- 3. Gender-wise Attrition
SELECT
    Gender,
    COUNT(*) AS total_employees,
    SUM(Attrition = 'Yes') AS employees_left,
    ROUND(100.0 * SUM(Attrition = 'Yes') / COUNT(*), 2)
        AS attrition_rate
FROM `wa_fn-usec_-hr-employee-attrition`
GROUP BY Gender;


-- 4. Age Group-wise Attrition
SELECT
    CASE
        WHEN `ï»¿Age` < 25 THEN '18-24'
        WHEN `ï»¿Age` BETWEEN 25 AND 34 THEN '25-34'
        WHEN `ï»¿Age` BETWEEN 35 AND 44 THEN '35-44'
        WHEN `ï»¿Age` BETWEEN 45 AND 54 THEN '45-54'
        ELSE '55+'
    END AS age_group,
    COUNT(*) AS total_employees,
    SUM(Attrition = 'Yes') AS employees_left,
    ROUND(100.0 * SUM(Attrition = 'Yes') / COUNT(*), 2)
        AS attrition_rate
FROM `wa_fn-usec_-hr-employee-attrition`
GROUP BY age_group
ORDER BY MIN(`ï»¿Age`);


-- 5. Salary-wise Attrition
SELECT
    CASE
        WHEN MonthlyIncome < 3000 THEN 'Low Salary'
        WHEN MonthlyIncome BETWEEN 3000 AND 5000
            THEN 'Lower-Middle Salary'
        WHEN MonthlyIncome BETWEEN 5001 AND 10000
            THEN 'Upper-Middle Salary'
        ELSE 'High Salary'
    END AS salary_group,
    COUNT(*) AS total_employees,
    SUM(Attrition = 'Yes') AS employees_left,
    ROUND(100.0 * SUM(Attrition = 'Yes') / COUNT(*), 2)
        AS attrition_rate
FROM `wa_fn-usec_-hr-employee-attrition`
GROUP BY salary_group
ORDER BY MIN(MonthlyIncome);


-- 6. Job Role-wise Attrition
SELECT
    JobRole,
    COUNT(*) AS total_employees,
    SUM(Attrition = 'Yes') AS employees_left,
    ROUND(100.0 * SUM(Attrition = 'Yes') / COUNT(*), 2)
        AS attrition_rate
FROM `wa_fn-usec_-hr-employee-attrition`
GROUP BY JobRole
ORDER BY attrition_rate DESC;


-- 7. Overtime-wise Attrition
SELECT
    OverTime,
    COUNT(*) AS total_employees,
    SUM(Attrition = 'Yes') AS employees_left,
    ROUND(100.0 * SUM(Attrition = 'Yes') / COUNT(*), 2)
        AS attrition_rate
FROM `wa_fn-usec_-hr-employee-attrition`
GROUP BY OverTime;


-- 8. Job Satisfaction-wise Attrition
SELECT
    JobSatisfaction,
    COUNT(*) AS total_employees,
    SUM(Attrition = 'Yes') AS employees_left,
    ROUND(100.0 * SUM(Attrition = 'Yes') / COUNT(*), 2)
        AS attrition_rate
FROM `wa_fn-usec_-hr-employee-attrition`
GROUP BY JobSatisfaction
ORDER BY JobSatisfaction;


-- 9. Work-Life Balance-wise Attrition
SELECT
    WorkLifeBalance,
    COUNT(*) AS total_employees,
    SUM(Attrition = 'Yes') AS employees_left,
    ROUND(100.0 * SUM(Attrition = 'Yes') / COUNT(*), 2)
        AS attrition_rate
FROM `wa_fn-usec_-hr-employee-attrition`
GROUP BY WorkLifeBalance
ORDER BY WorkLifeBalance;


-- 10. Years at Company-wise Attrition
SELECT
    CASE
        WHEN YearsAtCompany <= 2 THEN '0-2 Years'
        WHEN YearsAtCompany BETWEEN 3 AND 5 THEN '3-5 Years'
        WHEN YearsAtCompany BETWEEN 6 AND 10 THEN '6-10 Years'
        WHEN YearsAtCompany BETWEEN 11 AND 20 THEN '11-20 Years'
        ELSE '21+ Years'
    END AS experience_group,
    COUNT(*) AS total_employees,
    SUM(Attrition = 'Yes') AS employees_left,
    ROUND(100.0 * SUM(Attrition = 'Yes') / COUNT(*), 2)
        AS attrition_rate
FROM `wa_fn-usec_-hr-employee-attrition`
GROUP BY experience_group
ORDER BY MIN(YearsAtCompany);


-- 11. Distance from Home-wise Attrition
SELECT
    CASE
        WHEN DistanceFromHome <= 5 THEN 'Near (1-5)'
        WHEN DistanceFromHome BETWEEN 6 AND 10 THEN 'Medium (6-10)'
        WHEN DistanceFromHome BETWEEN 11 AND 20 THEN 'Far (11-20)'
        ELSE 'Very Far (21+)'
    END AS distance_group,
    COUNT(*) AS total_employees,
    SUM(Attrition = 'Yes') AS employees_left,
    ROUND(100.0 * SUM(Attrition = 'Yes') / COUNT(*), 2)
        AS attrition_rate
FROM `wa_fn-usec_-hr-employee-attrition`
GROUP BY distance_group
ORDER BY MIN(DistanceFromHome);


-- 12. Total Working Years-wise Attrition
SELECT
    CASE
        WHEN TotalWorkingYears <= 2 THEN '0-2 Years'
        WHEN TotalWorkingYears BETWEEN 3 AND 5 THEN '3-5 Years'
        WHEN TotalWorkingYears BETWEEN 6 AND 10 THEN '6-10 Years'
        WHEN TotalWorkingYears BETWEEN 11 AND 20 THEN '11-20 Years'
        ELSE '21+ Years'
    END AS experience_group,
    COUNT(*) AS total_employees,
    SUM(Attrition = 'Yes') AS employees_left,
    ROUND(100.0 * SUM(Attrition = 'Yes') / COUNT(*), 2)
        AS attrition_rate
FROM `wa_fn-usec_-hr-employee-attrition`
GROUP BY experience_group
ORDER BY MIN(TotalWorkingYears);









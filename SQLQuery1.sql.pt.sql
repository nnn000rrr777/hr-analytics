
-- 1) Count employees and average salary by department
SELECT Department, COUNT(*) AS emp_cnt, AVG(MonthlyIncome) AS avg_income
FROM dbo.hr_employees
GROUP BY Department;

-- 2) Compare each employee salary with their department average
SELECT EmpID, Department, MonthlyIncome, AVG(MonthlyIncome) OVER (PARTITION BY Department) AS avg_inc
FROM dbo.hr_employees;

-- 3) Total employees per job role
SELECT JobRole, COUNT(*) AS total_emp
FROM dbo.hr_employees
GROUP BY JobRole;

-- 4) Low job satisfaction (<= 2) count per job role
SELECT JobRole, SUM(CASE WHEN JobSatisfaction <= 2 THEN 1 ELSE 0 END) AS low_sat
FROM dbo.hr_employees GROUP BY JobRole;

-- 5) High earners (> 10k) per department
SELECT Department, SUM(CASE WHEN MonthlyIncome > 10000 THEN 1 ELSE 0 END) AS high_inc
FROM dbo.hr_employees GROUP BY Department;

-- 6) New joiners (<= 2 years) per department
SELECT Department, SUM(CASE WHEN YearsAtCompany <= 2 THEN 1 ELSE 0 END) AS new_emp
FROM dbo.hr_employees GROUP BY Department;

--insights
--R&D is the largest department (about 65% of employees) but has the lowest average salary (6,281). Sales has the highest (6,950).
--Averages hide the real picture: only about 33% of employees earn above their own department's average.
--Job satisfaction is low across the board: 38.7% of employees rate it 2 or below. HR is the worst at 50%, followed by Manager at 41%.
--New joiners (2 years or less) make up about 23% of every department.

--recommendation 
--Focus retention efforts on the first two years with onboarding and mentoring.
--Review pay structure using medians and salary bands instead of averages, especially in Sales and HR.
--Run a satisfaction survey for HR and Manager roles first.
--Add percentages and attrition to the queries so small and large groups can be compared fairly.
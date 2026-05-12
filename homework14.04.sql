-- Task 1
SELECT
	department_id		AS[Department_ID],
	COUNT(*)			AS[Employee_Count],
	SUM(salary)			AS[Total_salary],
	AVG(salary)			AS[Avg_salary],
	MIN(salary)			AS[Min_salary],
	MAX(salary)			AS[Max_salary]
FROM employees
GROUP BY department_id

-- Task 2
SELECT
	YEAR(birthday)					AS[Birth_Year],
	COUNT(*)						AS[Employee_Count],
	COUNT(DISTINCT department_id)	AS[Departments_Count],
	AVG(SALARY)						AS[Avg_salary]
FROM employees
GROUP BY YEAR(birthday)
ORDER BY Birth_Year

-- Task 3
SELECT
	manager_id				AS[Manager_id],
	COUNT(*)				AS[Subordinates_Count],
	AVG(salary)				AS[Avg_Subordinates_salary],
	SUM(salary)				AS[Total_Subordinates_Salary]
FROM employees
WHERE manager_id IS NOT NULL
GROUP BY manager_id

-- Task 4
SELECT
	DATEDIFF(YEAR, hire_date, GETDATE())		AS[Year_Worked],
	COUNT(*)									AS[Employee_Count],
	AVG(salary)									AS[Avg_Salary],
	COUNT(CASE WHEN bonus_percent IS NOT NULL THEN 1 END)	AS[Employees_With_Bonus]
FROM employees
GROUP BY DATEDIFF(YEAR, hire_date, GETDATE())
ORDER BY Year_Worked;
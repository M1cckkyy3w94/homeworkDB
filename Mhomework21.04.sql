-- Task 1
SELECT
	e.last_name				AS[Employee_Name],
	m.last_name				AS[Manager_Name],
	e.department_id			AS[Department]
FROM employees e LEFT JOIN employees m ON e.manager_id = m.manager_id


-- Task 2
SELECT
	d.id		AS[Department_id],
	d.title		AS[Department_title]
FROM departments d LEFT JOIN employees e ON d.id = e.department_id
WHERE e.department_id IS NULL;

-- Task 3
SELECT
	d.title							AS[Department],
	COUNT(e.department_id)			AS[Employee_Count],
	SUM(e.salary)					AS[Total_Salary],
	AVG(e.salary)					AS[Avg_Salary]
FROM departments d JOIN employees e ON d.id = e.department_id
GROUP BY d.id, d.title;


-- Task 4
SELECT
	p.title				AS[Position],
	COUNT(*)			AS[Employee_Count],
	MIN(salary)			AS[Min_Salary],
	AVG(salary)			AS[Avg_Salary],
	MAX(salary)			AS[Max_Salary]
FROM employees e LEFT JOIN positions p ON e.position_id = p.id
GROUP BY p.id, p.title;
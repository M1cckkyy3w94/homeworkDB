-- Задача 1
SELECT
	last_name,
	first_name,
	salary,
	CASE
	WHEN salary>=2000 THEN 'HIGH'
	WHEN salary>=1600 THEN 'MEDIUM'
	ELSE 'LOW'
	END										AS[Evalution]
FROM employees
WHERE department_id IN (3)
ORDER BY evalution;

-- Задача 2
SELECT
	last_name,
	first_name,
	email,
	birthday
FROM employees
WHERE last_name LIKE N'%О%'
	AND email LIKE N'%.com%'
	AND YEAR(birthday) IN (1982, 1983);

-- Задача 3
SELECT
	last_name,
	salary,
	IIF(bonus_percent IS NOT NULL, 'has bonus', 'no bonus')		AS[Bonus_status]
FROM employees 
WHERE salary >= 1500 AND salary <= 2500

-- Задача 4
SELECT DISTINCT TOP 2
	last_name,
	first_name,
	department_id,
	salary
FROM employees
WHERE department_id IN (1,3)
ORDER BY salary DESC;

-- Задача 5
SELECT
	CONCAT(last_name, ' ', first_name, ' ', middle_name)			AS[full_name],
	salary + salary * ISNULL(bonus_percent, 0) / 100				AS [salary_with_bonus]
FROM employees
WHERE middle_name IS NULL;


-- Задача 6
SELECT
	COUNT(id)				AS[total_employes],
	COUNT(bonus_percent)	AS[total_with_bonus],
	MAX(salary)				AS[max_salary],
	MIN(salary)				AS[min_salary],
	AVG(salary)				AS[avg_salary],
	SUM(salary)				AS[total_salary_fund]
FROM employees

--Задача 7
SELECT
	COUNT(*)								AS [Кол-во сотрудников],
	COUNT(DISTINCT department_id)			AS[it_unique_departments],
	SUM(salary/100*ISNULL(bonus_percent,0))	AS[Сумма бонусов],
	AVG(salary)								AS[it_avg_salary]	
FROM employees
WHERE department_id = 3;

--Задача 8
SELECT TOP 3
	CASE
	WHEN salary<=2000 THEN 'A' ELSE 'B'
	END
	last_name,
	first_name,
	salary
FROM employees
ORDER BY 
	CASE WHEN salary < 2000 THEN 0 ELSE 1 END,
	last_name;

--Задача 9
SELECT
	last_name,
	first_name,
	birthday,
	DATEdIFF(YEAR, birthday, GETDATE()) AS [age]
FROM employees
WHERE DATEDIFF(YEAR, birthday, GETDATE()) > 40
ORDER BY age DESC;

--Задача 10
SELECT 
	SUM(SALARY+SALARY/100*COALESCE(bonus_percent, extra_percent, 0)) AS total_fund,
	COUNT(id) AS employyes_count,
	AVG(salary + salary / 100.0 * COALESCE(bonus_percent, extra_percent, 0)) AS avg_payment
FROM employees
WHERE department_id NOT IN (4, 5);
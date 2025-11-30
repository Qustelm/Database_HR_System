-- Определить среднюю зарплату по уровням должностей в каждом департаменте и показать только департаменты с минимум 3 сотрудниками
-- создаем CTE, в котором храним количество работников, среднюю зп,
-- должность и отдел
WITH advanced_salaries_table AS 
(
-- делаем естественное соединение по имени отдела (оно уникально)
-- и находим количество работников на каждом отделе
SELECT COUNT(e.id) AS cnt, name, average_salary, title FROM employees AS e 
JOIN departments AS d ON e.department_id = d.id
NATURAL JOIN
(
-- выбираем среднюю зп по отделу и должности на отделе
SELECT AVG(salary) AS average_salary, name, title FROM 
employees AS e
-- объединяем последовательно с departments (для имени отдела),
-- с employee_positions (для id должности) и positions (для названия должности)
JOIN departments AS d ON d.id = e.department_id
JOIN employee_positions AS ep ON ep.employee_id = e.id
JOIN positions AS pos ON pos.id = position_id
-- Выбираем только те строки, в которых end_date IS NULL (текущая должность)
WHERE end_date IS NULL
-- группируем по имени отдела и должности
GROUP BY name, title
) 
-- группируем по средней зп, имени и названию должности
GROUP BY average_salary, name, title
)
-- выбираем необходимые поля, причем кол-во работников > 3
SELECT name, title, average_salary FROM advanced_salaries_table WHERE cnt > 3;
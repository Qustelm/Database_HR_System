-- Выбрать каждый департамент и количество работников на нем
SELECT COUNT(e.id), name FROM employees AS e
JOIN departments AS d ON d.id = e.department_id
GROUP BY name;
-- объединяем employyes с departments по 
-- соответствию id департамента, после чего 
-- группирем по имени отдела и считаем работников
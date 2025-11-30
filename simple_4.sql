-- Вывести всех менеджеров и названия отделов
SELECT first_name, last_name, name 
FROM departments AS d 
JOIN employees AS e 
ON d.manager_id = e.id;
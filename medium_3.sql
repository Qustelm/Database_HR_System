--Выбрать всех сотрудников, которые занимают должность в IT-департаменте, вывести для каждого имя, фамилию, текущую должность и уровень этой должности.
SELECT first_name, last_name, title, level FROM employee_positions AS ep
-- объединяем employee_positions и employees. Таким образом, получим
-- таблицу, в которой будет ВСЯ необходимая инфа о пользователях
JOIN employees AS e ON ep.employee_id = e.id
-- объединяем с positions для получения названия должностей
JOIN positions AS pos ON ep.position_id = pos.id
-- объединяем с departments для получения названия отделов
JOIN departments AS d ON e.department_id = d.id
-- фильтруем так, чтобы каждая должность для работника была текущей и
-- работник был на IT-отделе
WHERE end_date IS NULL AND name = 'IT';
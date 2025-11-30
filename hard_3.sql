-- Вывести топ-5 сотрудников с наибольшим количеством должностей внутри компании за последние 10 лет, показав их текущую должность, а также департамент.
SELECT first_name, last_name, employee_id_, department_id, cnt, name, title FROM 
(
-- выбираем имя, айди сотрудника/отдела и количество ПЕРЕХОДОВ (*)
SELECT first_name, last_name, e.id AS employee_id_, department_id, COUNT(employee_id) AS cnt FROM 
-- соединяем employyes и employee_positions, тогда получим имена сотрудников и их историю
employee_positions AS ep
JOIN employees AS e ON e.id = ep.employee_id
-- выбираем только те должности, на которые сотрудники поступили не ранее 10 лет назад
WHERE EXTRACT(YEAR FROM start_date) > EXTRACT(YEAR FROM CURRENT_DATE) - 10
-- группируем по айди сотрудника, тогда получим группы должностей
GROUP BY e.id, e.first_name, e.last_name, department_id
)
-- объединям (*) с отделами для получения имени отдела
JOIN departments AS d ON d.id = department_id
-- объединяем с employee_positions для получения текущей должности
LEFT JOIN employee_positions AS ep 
ON ep.employee_id = employee_id_
LEFT JOIN positions AS pos ON pos.id = ep.position_id
-- сортируем по убыванию
WHERE end_date IS NULL
ORDER BY cnt DESC
LIMIT 5;
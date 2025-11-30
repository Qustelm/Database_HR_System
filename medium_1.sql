SELECT first_name, last_name, name FROM employees 
JOIN departments ON employees.department_id=departments.id 
WHERE departments.name = 'IT';
-- объединяем employyes с departments по 
-- соответствию id департамента, после чего 
-- выбираем только сотрудников с IT-отдела
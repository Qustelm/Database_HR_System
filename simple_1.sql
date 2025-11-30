-- Вывести всех сотрудников IT-департамента
SELECT * FROM 
employees JOIN departments 
ON employees.department_id=departments.id 
WHERE departments.name = 'IT';
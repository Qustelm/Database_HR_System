-- Определить самый популярный отдел. Вывести его название и кол-во работников (т.е. в случае наличия двух и более отделов с равным количеством работников выводиться должны все такие отделы)
-- создаем CTE, которая будет содержать 
-- названия отделов и количество работников в каждом
WITH departments_with_counts AS (
    SELECT COUNT(*) AS cnt, name FROM 
    employees AS ep
    -- объединяем таблицы по id департамента 
    JOIN departments AS d 
    ON d.id = ep.department_id
    -- группируем по имени отдела
    GROUP BY d.name
)
SELECT * 
FROM departments_with_counts
-- выводим отделы, где количество работников равно
-- максимальному по cnt в исходной CTE
WHERE cnt = (SELECT MAX(cnt) FROM departments_with_counts);
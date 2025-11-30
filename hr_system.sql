DROP DATABASE IF EXISTS hr_system;
CREATE DATABASE hr_system WITH ENCODING 'UTF-8';
\c hr_system

CREATE TABLE departments (
id SERIAL PRIMARY KEY,
name VARCHAR(100),
manager_id INTEGER,
budget DECIMAL(12,2) CHECK (budget >= 0)
);

CREATE TABLE employees(
id SERIAL PRIMARY KEY,
first_name VARCHAR(100) NOT NULL,
last_name VARCHAR(100) NOT NULL,
email VARCHAR(100) UNIQUE NOT NULL,
hire_date DATE NOT NULL,
salary DECIMAL(12,2) CHECK (salary >= 0),
department_id INTEGER);

CREATE TABLE positions(
id SERIAL PRIMARY KEY,
title VARCHAR(100) NOT NULL,
level VARCHAR(20) CHECK (level IN ('Junior', 'Middle', 'Senior', 'Lead')));

CREATE TABLE employee_positions(
id SERIAL PRIMARY KEY,
employee_id INTEGER NOT NULL,
position_id INTEGER NOT NULL,
start_date DATE NOT NULL,
end_date DATE);

CREATE TABLE recruitment (
id SERIAL PRIMARY KEY,
position_id INTEGER NOT NULL,
department_id INTEGER NOT NULL,
status VARCHAR(20) CHECK (status IN ('Open', 'Closed', 'On Hold')),
salary_range_min DECIMAL(12,2) CHECK (salary_range_min >= 0),
salary_range_max DECIMAL(12,2) CHECK (salary_range_max >= salary_range_min),
opened_date DATE NOT NULL);

CREATE EXTENSION IF NOT EXISTS btree_gist;
ALTER TABLE employee_positions 
ADD EXCLUDE USING gist (
    employee_id WITH =,
    daterange(start_date, end_date, '[]') WITH && 
);


INSERT INTO departments (name, manager_id, budget) VALUES
('Human Resources', NULL, 250000.00),
('Finance', NULL, 500000.00),
('IT', NULL, 800000.00),
('Marketing', NULL, 300000.00),
('Logistics', NULL, 200000.00),
('Research & Development', NULL, 600000.00),
('Sales', NULL, 450000.00),
('Customer Support', NULL, 350000.00),
('Legal', NULL, 280000.00);


INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES
('Ivan', 'Ivanov', 'i.ivanov@company.com', '2020-03-15', 85000.00, 1),
('Maria', 'Petrova', 'm.petrova@company.com', '2019-07-22', 92000.00, 1),
('Sergey', 'Sidorov', 's.sidorov@company.com', '2021-11-05', 75000.00, 1),
('Anna', 'Kozlova', 'a.kozlova@company.com', '2018-05-30', 110000.00, 1),
('Dmitry', 'Volkov', 'd.volkov@company.com', '2022-01-10', 68000.00, 1),
('Elena', 'Morozova', 'e.morozova@company.com', '2020-09-14', 95000.00, 1),
('Alexey', 'Novikov', 'a.novikov@company.com', '2021-02-28', 65000.00, 2),
('Olga', 'Pavlova', 'o.pavlova@company.com', '2019-11-11', 78000.00, 2),
('Irina', 'Fedorova', 'i.fedorova@company.com', '2022-06-19', 58000.00, 2),
('Maxim', 'Orlov', 'm.orlov@company.com', '2020-12-03', 72000.00, 2),
('Andrey', 'Belyaev', 'a.belyaev@company.com', '2018-08-27', 90000.00, 3),
('Tatiana', 'Guseva', 't.guseva@company.com', '2021-04-01', 82000.00, 3),
('Pavel', 'Kuznetsov', 'p.kuznetsov@company.com', '2019-09-09', 105000.00, 3),
('Svetlana', 'Vasina', 's.vasina@company.com', '2022-03-22', 69000.00, 3),
('Nikolay', 'Zhukov', 'n.zhukov@company.com', '2020-07-07', 88000.00, 3),
('Grigory', 'Ershov', 'g.ershova@company.com', '2018-06-20', 125000.00, 4),
('Valentina', 'Medvedeva', 'v.medvedeva@company.com', '2020-10-05', 98000.00, 4),
('Boris', 'Komarov', 'b.komarov@company.com', '2021-07-14', 110000.00, 4),
('Alisa', 'Shcherbakova', 'a.shcherbakova@company.com', '2019-03-22', 95000.00, 4),
('Natalia', 'Vorobeva', 'n.vorobeva@company.com', '2020-04-25', 82000.00, 5),
('Ekaterina', 'Sorokina', 'e.sorokina@company.com', '2021-11-08', 52000.00, 5),
('Denis', 'Kalinin', 'd.kalinin@company.com', '2022-03-17', 48000.00, 5),
('Larisa', 'Zaitseva', 'l.zaitseva@company.com', '2019-12-01', 58000.00, 5),
('Mikhail', 'Belov', 'm.belov@company.com', '2022-01-11', 78000.00, 6),
('Roman', 'Golubev', 'r.golubev@company.com', '2022-09-30', 68000.00, 6),
('Viktor', 'Sokolov', 'v.sokolov@company.com', '2021-08-12', 75000.00, 6),
('Yulia', 'Simonova', 'y.simonova@company.com', '2023-02-20', 55000.00, 7),
('Stepan', 'Gavrilov', 's.gavrilov@company.com', '2023-03-01', 62000.00, 7),
('Polina', 'Davydova', 'p.davydova@company.com', '2023-02-14', 57000.00, 7),
('Konstantin', 'Efimov', 'k.efimov@company.com', '2023-01-30', 71000.00, 8),
('Artem', 'Lebedev', 'a.lebedev@company.com', '2023-01-15', 60000.00, 8),
('Oleg', 'Romanov', 'o.romanov@company.com', '2020-08-15', 115000.00, 9),
('Galina', 'Krylova', 'g.krylova@company.com', '2021-05-20', 89000.00, 9),
('Fedor', 'Danilov', 'f.danilov@company.com', '2022-09-10', 72000.00, 9),
('Igor', 'Makarov', 'i.makarov@company.com', '2023-04-01', 53000.00, NULL),
('Sofia', 'Egorova', 's.egorova@company.com', '2023-04-05', 59000.00, NULL);


INSERT INTO positions (title, level) VALUES
('HR Manager', 'Middle'),
('HR Specialist', 'Junior'),
('Recruiter', 'Middle'),
('Accountant', 'Middle'),
('Senior Accountant', 'Senior'),
('Financial Analyst', 'Senior'),
('IT Support', 'Junior'),
('Software Developer', 'Middle'),
('Senior Developer', 'Senior'),
('Team Lead', 'Lead'),
('DevOps Engineer', 'Senior'),
('Marketing Manager', 'Middle'),
('SEO Specialist', 'Junior'),
('Content Manager', 'Middle'),
('Logistics Coordinator', 'Junior'),
('Supply Chain Manager', 'Senior'),
('Sales Manager', 'Middle'),
('Senior Sales Manager', 'Senior'),
('Customer Support Agent', 'Junior'),
('Team Lead Support', 'Lead'),
('Research Scientist', 'Senior'),
('Data Analyst', 'Middle'),
('Legal Counsel', 'Senior'),
('Junior Lawyer', 'Junior'),
('Product Manager', 'Senior'),
('Project Manager', 'Middle'),
('QA Engineer', 'Middle'),
('Business Analyst', 'Middle'),
('System Administrator', 'Middle'),
('R&D Engineer', 'Middle'),
('Senior R&D Engineer', 'Senior'),
('Sales Representative', 'Junior'),
('Senior Legal Counsel', 'Senior'),
('Compliance Officer', 'Middle');


INSERT INTO employee_positions (employee_id, position_id, start_date, end_date) VALUES
(1, 2, '2020-03-15', '2021-06-30'),
(1, 1, '2021-07-01', NULL),
(2, 3, '2019-07-22', NULL),
(3, 2, '2021-11-05', NULL),
(4, 4, '2018-05-30', '2020-12-31'), 
(4, 5, '2021-01-01', NULL),
(7, 4, '2021-02-28', NULL),
(8, 6, '2019-11-11', NULL),
(9, 13, '2022-06-19', NULL),
(10, 14, '2020-12-03', NULL),
(11, 8, '2018-08-27', '2020-05-31'),
(11, 9, '2020-06-01', '2022-03-31'), 
(11, 10, '2022-04-01', NULL),
(12, 8, '2021-04-01', NULL),
(13, 11, '2019-09-09', NULL),
(14, 15, '2022-03-22', NULL),
(15, 16, '2020-07-07', NULL),
(16, 12, '2018-06-20', NULL),
(17, 13, '2020-10-05', NULL),
(18, 14, '2021-07-14', NULL),
(19, 12, '2019-03-22', NULL),
(20, 15, '2020-04-25', NULL),
(21, 16, '2021-11-08', '2022-12-31'), 
(21, 10, '2023-01-01', NULL),
(22, 15, '2022-03-17', NULL),
(23, 15, '2019-12-01', NULL),
(24, 30, '2022-01-11', NULL),
(25, 31, '2022-09-30', NULL),
(26, 21, '2021-08-12', NULL),
(27, 32, '2023-02-20', NULL),
(28, 17, '2023-03-01', NULL),
(29, 18, '2023-02-14', NULL),
(30, 19, '2023-01-30', NULL),
(31, 20, '2023-01-15', NULL),
(32, 23, '2020-08-15', NULL),
(33, 24, '2021-05-20', NULL),
(34, 34, '2022-09-10', NULL),
(35, 27, '2023-04-01', NULL),
(36, 28, '2023-04-05', NULL),
(5, 2, '2022-01-10', NULL),
(6, 3, '2020-09-14', NULL);

INSERT INTO recruitment (position_id, department_id, status, salary_range_min, salary_range_max, opened_date) VALUES
(9, 3, 'On Hold', 120000.00, 180000.00, '2023-03-01'),
(11, 3, 'Open', 110000.00, 160000.00, '2023-03-12'),
(10, 3, 'Open', 90000.00, 130000.00, '2023-03-15'),
(26, 3, 'On Hold', 85000.00, 120000.00, '2023-04-10'),
(27, 3, 'Open', 75000.00, 100000.00, '2023-04-12'),
(12, 4, 'Open', 80000.00, 110000.00, '2023-03-10'),
(13, 4, 'Closed', 40000.00, 55000.00, '2023-01-20'),
(17, 4, 'Open', 70000.00, 95000.00, '2023-03-20'),    
(18, 4, 'On Hold', 90000.00, 130000.00, '2023-03-22'),
(16, 5, 'Open', 90000.00, 130000.00, '2023-02-28'), 
(15, 5, 'Closed', 50000.00, 70000.00, '2022-12-10'),
(21, 5, 'Open', 110000.00, 160000.00, '2023-03-25'),  
(22, 5, 'On Hold', 80000.00, 110000.00, '2023-03-28'),
(25, 5, 'Open', 120000.00, 170000.00, '2023-04-05'),
(6, 2, 'On Hold', 95000.00, 140000.00, '2023-03-05'),
(28, 2, 'On Hold', 90000.00, 125000.00, '2023-04-15'),
(2, 1, 'Closed', 45000.00, 60000.00, '2023-01-15'),
(1, 1, 'Closed', 70000.00, 95000.00, '2021-05-15'),
(23, 1, 'Open', 95000.00, 140000.00, '2023-04-01'),
(30, 6, 'Open', 85000.00, 115000.00, '2023-04-18'),
(31, 6, 'On Hold', 100000.00, 150000.00, '2023-04-20'),
(32, 7, 'Open', 45000.00, 65000.00, '2023-04-22'),
(17, 7, 'On Hold', 75000.00, 100000.00, '2023-04-25'),
(19, 8, 'Open', 40000.00, 55000.00, '2023-04-28'),
(20, 8, 'On Hold', 60000.00, 85000.00, '2023-05-01'),
(24, 9, 'Open', 50000.00, 70000.00, '2023-05-05'),
(33, 9, 'On Hold', 90000.00, 130000.00, '2023-05-08');


UPDATE departments SET manager_id = 1 WHERE id = 1;
UPDATE departments SET manager_id = 8 WHERE id = 2;
UPDATE departments SET manager_id = 11 WHERE id = 3;
UPDATE departments SET manager_id = 16 WHERE id = 4;
UPDATE departments SET manager_id = 21 WHERE id = 5;
UPDATE departments SET manager_id = 24 WHERE id = 6;
UPDATE departments SET manager_id = 28 WHERE id = 7;
UPDATE departments SET manager_id = 31 WHERE id = 8;
UPDATE departments SET manager_id = 32 WHERE id = 9;


ALTER TABLE departments
ADD FOREIGN KEY (manager_id) REFERENCES employees(id);

ALTER TABLE employees
ADD FOREIGN KEY (department_id) REFERENCES departments(id);

ALTER TABLE employee_positions
ADD FOREIGN KEY (employee_id) REFERENCES employees(id),
ADD FOREIGN KEY (position_id) REFERENCES positions(id);

ALTER TABLE recruitment
ADD FOREIGN KEY (position_id) REFERENCES positions(id),
ADD FOREIGN KEY (department_id) REFERENCES departments(id);


CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email);

CREATE INDEX idx_employee_positions_employee ON employee_positions(employee_id);
CREATE INDEX idx_employee_positions_position ON employee_positions(position_id);
CREATE INDEX idx_employee_positions_dates ON employee_positions(start_date, end_date);

CREATE INDEX idx_recruitment_department ON recruitment(department_id);
CREATE INDEX idx_recruitment_position ON recruitment(position_id);
CREATE INDEX idx_recruitment_status ON recruitment(status);
CREATE INDEX idx_recruitment_dates ON recruitment(opened_date);

CREATE INDEX idx_departments_manager ON departments(manager_id);
CREATE INDEX idx_departments_name ON departments(name);
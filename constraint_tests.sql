-- =====================================================================
-- Constraint tests - run AFTER employee_database.sql
-- Statements marked "expected error" are meant to FAIL.
-- Run with:  mysql -u root -p --force < constraint_tests.sql
-- =====================================================================

-- STEP T1: NOT NULL, UNIQUE and PRIMARY KEY (expected errors)
USE employee;
INSERT INTO departments VALUES (5, 'HR');                    -- duplicate name
INSERT INTO departments VALUES (6, NULL);                    -- null name
INSERT INTO departments VALUES (1, 'Legal');                 -- duplicate id
INSERT INTO locations (location_name) VALUES ('Chennai');    -- duplicate location
INSERT INTO locations (location_name) VALUES (NULL);         -- null location

-- STEP T2: name, gender, age and foreign key rules (expected errors)
USE employee;
INSERT INTO employees (employee_id, age) VALUES (201, 25);                                  -- no name
INSERT INTO employees (employee_id, employee_name, gender, age) VALUES (202, 'A', 'X', 25); -- bad gender
INSERT INTO employees (employee_id, employee_name, age) VALUES (203, 'B', 17);              -- under 18
INSERT INTO employees (employee_id, employee_name, age, department_id) VALUES (204, 'C', 25, 99); -- no such department
INSERT INTO employees (employee_id, employee_name, age, location_id) VALUES (205, 'D', 25, 99);   -- no such location

-- STEP T3: DEFAULT hire_date and AUTO_INCREMENT (these succeed)
USE employee;
START TRANSACTION;
INSERT INTO employees (employee_id, employee_name, gender, age) VALUES (301, 'Divya', 'F', 24);
SELECT employee_id, employee_name, hire_date FROM employees WHERE employee_id = 301;
INSERT INTO locations (location_name) VALUES ('Coimbatore');
SELECT * FROM locations;
ROLLBACK;

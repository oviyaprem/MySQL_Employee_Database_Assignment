# 🗄️ MySQL Assignment 1: DDL Commands and Constraints

![MySQL](https://img.shields.io/badge/MySQL-8.4-4479A1?logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-DDL%20%2B%20Constraints-14532D)

Data Analytics, Module 3: designing and managing an **Employee Database** with MySQL DDL commands and constraints.

**Prepared by:** Oviya

## 📁 Files

| File | Description |
|---|---|
| [employee_database.sql](employee_database.sql) | Main script: DDL commands, constraints, sample data, join and five analytical queries |
| [constraint_tests.sql](constraint_tests.sql) | Tests for the constraints (the invalid inserts are meant to fail) |
| [MySQL_Assignment_1_Execution_Screenshots.pdf](MySQL_Assignment_1_Execution_Screenshots.pdf) | All execution screenshots in one PDF |
| [screenshots](screenshots) | The individual screenshots |

## 🧱 Schema (final, with constraints)

| Table | Column | Type and constraints |
|---|---|---|
| departments | department_id | INT, primary key |
| departments | department_name | VARCHAR(100), NOT NULL, UNIQUE |
| locations | location_id | INT, primary key, AUTO_INCREMENT |
| locations | location_name | VARCHAR(30), NOT NULL, UNIQUE |
| employees | employee_id | INT, primary key |
| employees | employee_name | VARCHAR(50), NOT NULL |
| employees | gender | ENUM('M','F') |
| employees | age | INT, NOT NULL, CHECK (age >= 18) |
| employees | hire_date | DATE, NOT NULL, DEFAULT (CURRENT_DATE) |
| employees | designation | VARCHAR(100) |
| employees | salary | DECIMAL(10,2) |
| employees | department_id | INT, foreign key to departments |
| employees | location_id | INT, foreign key to locations |

## ✅ Tasks covered

| Command | What it does here |
|---|---|
| CREATE | Database and three related tables |
| ALTER | Add `email`, widen `designation`, drop `age`, rename `hire_date` to `date_of_joining` |
| RENAME | `Departments` to `Departments_Info`, `Location` to `Locations` |
| TRUNCATE | Empty the Employees table |
| DROP | Drop the Employees table, then the database |
| Constraints | PRIMARY KEY, FOREIGN KEY, UNIQUE, NOT NULL, CHECK, DEFAULT, AUTO_INCREMENT |

## 📸 Sample output

**Constraints on the recreated database**

<img src="screenshots/10_1.png" alt="Table structure and constraints" width="80%">

**Invalid rows rejected**

<img src="screenshots/16_1.png" alt="Constraint tests" width="80%">

## ▶️ How to run

Needs MySQL 8.0.16 or later.

```bash
mysql -u root -p < employee_database.sql
mysql -u root -p --force < constraint_tests.sql
```

The main script drops any existing database named `employee` before creating it.

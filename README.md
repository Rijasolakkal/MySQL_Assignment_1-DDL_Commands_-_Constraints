# MySQL_Assignment_1-DDL_Commands_-_Constraints
MySQL assignment DDL commands and constraints
# MySQL Assignment 1 – DDL Commands & Constraints

## Project Overview

This assignment focuses on understanding and implementing Data Definition Language (DDL) commands and constraints in MySQL.

The project uses an Employee Database consisting of three tables:

1. Departments
2. Location
3. Employees

**Database Name:** `employee`
---

## Part 1: DDL Commands

### 1. Database and Table Creation (CREATE)

Created the `employee` database and the three tables based on the provided schema.

```sql
CREATE DATABASE employee;
USE employee;

CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);

CREATE TABLE Location (
    location_id INT PRIMARY KEY,
    location VARCHAR(30)
);

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    gender ENUM('M','F'),
    age INT,
    hire_date DATE,
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10,2),
    FOREIGN KEY (department_id) REFERENCES Departments(department_id),
    FOREIGN KEY (location_id) REFERENCES Location(location_id)
);
```

### 2. Table Alteration (ALTER)

Performed the following structural changes to the Employees table.

**Add a new email column:**

```sql
ALTER TABLE Employees
ADD email VARCHAR(100);
```

**Modify the designation column:**

```sql
ALTER TABLE Employees
MODIFY designation VARCHAR(150);
```

**Drop the age column:**

```sql
ALTER TABLE Employees
DROP COLUMN age;
```

**Rename hire_date to date_of_joining:**

```sql
ALTER TABLE Employees
CHANGE hire_date date_of_joining DATE;
```

### 3. Table Renaming (RENAME)

```sql
RENAME TABLE Departments TO Departments_Info;

RENAME TABLE Location TO Locations;
```

### 4. Table Truncation (TRUNCATE)

Removed all records from the Employees table while retaining its structure.

```sql
TRUNCATE TABLE Employees;
```

### 5. Database and Table Dropping (DROP)

Dropped the Employees table and then the employee database.

```sql
DROP TABLE Employees;

DROP DATABASE employee;
```

---

## Part 2: Constraints

The database was recreated to implement the required constraints.

### 1. Database Recreation

```sql
DROP DATABASE IF EXISTS employee;

CREATE DATABASE employee;

USE employee;
```

### 2. Departments Table

**Requirements:**
- `department_id` must uniquely identify each department.
- `department_name` must not contain duplicate or NULL values.

```sql
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);
```

**Constraints used:**
- PRIMARY KEY
- NOT NULL
- UNIQUE

### 3. Location Table

**Requirements:**
- Automatically generate unique location IDs.
- Prevent NULL and duplicate location entries.

```sql
CREATE TABLE location (
    location_id INT PRIMARY KEY AUTO_INCREMENT,
    location VARCHAR(30) NOT NULL UNIQUE
);
```

**Constraints used:**
- PRIMARY KEY
- AUTO_INCREMENT
- NOT NULL
- UNIQUE

### 4. Employees Table

**Requirements:**
- Each employee must have a distinct identifier.
- Employee name must be provided.
- Gender must be either M or F.
- Employee age must be 18 or above.
- Hire date should default to the current date.
- Department and location IDs must reference their respective tables.

```sql
CREATE TABLE employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_name VARCHAR(50) NOT NULL,
    gender ENUM('M', 'F'),
    age INT CHECK (age >= 18),
    hire_date DATE DEFAULT (CURRENT_DATE),
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10,2),

    FOREIGN KEY (department_id)
        REFERENCES departments(department_id),

    FOREIGN KEY (location_id)
        REFERENCES location(location_id)
);
```

**Constraints used:**

- PRIMARY KEY – Ensures unique employee identification.
- NOT NULL – Ensures the employee name is provided.
- ENUM – Restricts gender values to M or F.
- CHECK – Ensures employee age is at least 18.
- DEFAULT – Automatically assigns the current date when hire_date is not specified.
- FOREIGN KEY – Establishes relationships between the Employees, Departments and Location tables.

---

## SQL Verification Commands

The following commands were used to inspect the table structures and constraints.

```sql
DESCRIBE departments;

DESCRIBE location;

DESCRIBE employees;

SHOW INDEX FROM location;

SHOW CREATE TABLE employees;
```

**Assignment:** MySQL Assignment 1 – DDL Commands & Constraints

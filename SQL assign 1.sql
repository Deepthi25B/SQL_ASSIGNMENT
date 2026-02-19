CREATE DATABASE Employee;
USE Employee;

CREATE TABLE Departments(
department_id INT,
department_name VARCHAR(100)
);
CREATE TABLE Location(
location_id INT,
location VARCHAR(30)
);
CREATE TABLE Employees(
employee_id INT PRIMARY KEY,
employee_name VARCHAR(50) NOT NULL,
gender ENUM("M","F"),
age INT CHECK(age>=18),
hire_date DATE DEFAULT(CURRENT_TIMESTAMP),
designation VARCHAR(100),
department_id INT,
location_id INT,
salary DECIMAL(10,2)
);
ALTER TABLE Employees
ADD email VARCHAR(100);
ALTER TABLE Employees
MODIFY designation VARCHAR(200);
ALTER TABLE Employees
DROP age;
ALTER TABLE Employees
RENAME COLUMN hire_date TO date_of_joining;
RENAME TABLE Departments TO Departments_Info;
RENAME TABLE Location TO Locations;
TRUNCATE TABLE Employees;
DROP TABLE Employees;
DROP DATABASE Employee;
DROP DATABASE IF EXISTS Employee;
CREATE DATABASE Employee;
USE Employee;
CREATE TABLE Departments(
department_id INT PRIMARY KEY,
department_name VARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE Location(
location_id INT PRIMARY KEY AUTO_INCREMENT,
location VARCHAR(30) NOT NULL UNIQUE
);
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50) NOT NULL,
    gender ENUM('M','F'),
    age INT CHECK (age >= 18),
    hire_date DATE DEFAULT(current_date),
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10,2),
    CONSTRAINT fk_department
        FOREIGN KEY (department_id)
        REFERENCES Departments(department_id),

    CONSTRAINT fk_location
        FOREIGN KEY (location_id)
        REFERENCES Location(location_id)
);
























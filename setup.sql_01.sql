--Create a new database named "CompanyDB."
create database CompanyDB
use CompanyDB
--Create a schema named "Sales" within the "CompanyDB" database.
go
create schema sales
go

--Create a table named "employees" with columns:
CREATE SEQUENCE sales.employees_id_sq
    AS INT
    START WITH 1
    INCREMENT BY 1

create table sales.employees(
employee_id INT  primary key default (next value for sales.employees_id_sq),
first_name VARCHAR,
last_name VARCHAR,
salary DECIMAL
)
ALTER TABLE sales.employees ALTER COLUMN first_name VARCHAR(50)
ALTER TABLE sales.employees ALTER COLUMN last_name VARCHAR(50)

--Alter the "employees" table to add a new column named "hire_date" with the data type DATE.
Alter table sales.employees
ADD hire_date Date

--Add mock data to this table using Mockaroo.

INSERT INTO sales.employees (first_name, last_name, salary, hire_date)
VALUES
    ('John',   'Smith',  62000, '20200315'),
    ('Jane',   'Brown',  55000, '20220610'),
    ('Omar',   'Salem',  50000, NULL),
    ('Sara',   'Adams',  45000, '20200920'),
    ('Mona',   'Hassan', 40000, '20210412'),
    ('Adam',   'Stone',  72000, '20190503'),
    ('Salma',  'Mansour',58000, '20201108'),
    ('Ali',    'Nasser', 48000, '20230215'),
    ('Nora',   'Wilson', 67000, '20210101'),
    ('Karim',  'Samir',  52000, '20220719'),
    ('Ayman',  'Saleh',  60000, '20200101'),
    ('Hana',   'Farid',  43000, '20240422')

SELECT *
FROM sales.employees
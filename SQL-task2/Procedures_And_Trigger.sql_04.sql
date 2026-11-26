-- Part 1

-- Create a table Employees with columns: Id, FirstName, LastName, Salary.
CREATE TABLE dbo.Employees (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Salary DECIMAL(10,2)
)
go

-- 1. Create GetAllEmployees to select all rows from Employees.
CREATE PROCEDURE dbo.GetAllEmployees
AS
BEGIN
    SELECT *
    FROM dbo.Employees;
END
go

-- 2. Create a stored procedure GetHighSalaryEmployees with one input parameter @MinSalary which Select all employees with Salary > @MinSalary
CREATE PROCEDURE dbo.GetHighSalaryEmployees
    @MinSalary DECIMAL(10,2)
AS
BEGIN
    SELECT *
    FROM dbo.Employees
    WHERE Salary > @MinSalary;
END
GO

-- 3. Create AddEmployee SP with @FirstName, @LastName, @Salary which Insert a new row into Employees. 
CREATE PROCEDURE dbo.AddEmployee
    @FirstName VARCHAR(50),
    @LastName VARCHAR(50),
    @Salary DECIMAL(10,2)
AS
BEGIN
    INSERT INTO dbo.Employees (FirstName, LastName, Salary)
    VALUES (@FirstName, @LastName, @Salary);
END
go

-- Part 2

-- Create a table EmployeeLog with columns: Id, EmployeeId, Action, ActionDate.
CREATE TABLE dbo.EmployeeLog (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    EmployeeId INT,
    [Action] VARCHAR(10),
    ActionDate DATETIME
)
go


--create AFTER INSERT Trigger which Automatically log when a new employee is added.

CREATE TRIGGER dbo.trg_EmployeeInsert
ON dbo.Employees
AFTER INSERT
AS
BEGIN
    INSERT INTO dbo.EmployeeLog (EmployeeId, [Action], ActionDate)
    SELECT Id, 'INSERT', GETDATE()
    FROM inserted
END
GO
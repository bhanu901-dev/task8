CREATE PROCEDURE GetEmployeeByDept
    @DeptID INT
AS
BEGIN
    SELECT * FROM Employees WHERE DepartmentID = @DeptID;
END;

EXEC GetEmployeeByDept 101;

CREATE FUNCTION GetEmployeeCountInDept(@DeptID INT)
RETURNS INT
AS
BEGIN
    DECLARE @EmpCount INT;
    SELECT @EmpCount = COUNT(*) FROM Employees WHERE DepartmentID = @DeptID;
    RETURN @EmpCount;
END

CREATE FUNCTION GetActiveEmployees(@IsActive BIT)
RETURNS TABLE
AS
RETURN
(
    SELECT * FROM Employees WHERE IsActive = @IsActive
);
CREATE PROCEDURE GetEmployeeData
    @DeptID INT,
    @ShowActiveOnly BIT
AS
BEGIN
    IF @ShowActiveOnly = 1
        SELECT * FROM Employees WHERE DepartmentID = @DeptID AND IsActive = 1;
    ELSE
        SELECT * FROM Employees WHERE DepartmentID = @DeptID;
END


# Write your MySQL query statement below

SELECT 
    d.name AS Department,
    e.name AS Employee,
    e.salary AS Salary
FROM Department AS d
INNER JOIN Employee AS e
    ON e.departmentId = d.id
WHERE e.salary = (
    SELECT MAX(e2.salary)
    FROM Employee AS e2
    WHERE e2.departmentId = e.departmentId
);
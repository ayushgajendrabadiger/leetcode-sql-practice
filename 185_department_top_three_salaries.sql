WITH ranked_employees AS (
    SELECT name,salary,departmentId,
    DENSE_RANK() OVER (
    PARTITION BY departmentId
    ORDER BY salary DESC
    ) AS rnk
FROM Employee
)
SELECT d.name AS Department,
       e1.name AS Employee,
       e1.salary AS Salary
FROM ranked_employees AS e1
JOIN Department AS d
ON e1.departmentId = d.id
WHERE rnk<=3;

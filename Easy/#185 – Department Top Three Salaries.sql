SELECT 
    department,
    Employee,
    salary
FROM (
    SELECT 
        d.name AS department,
        e.name AS Employee,
        e.salary,
        DENSE_RANK() OVER (
            PARTITION BY e.departmentId
            ORDER BY e.salary DESC
        ) AS rnk
    FROM Employee e
    JOIN Department d
        ON e.departmentId = d.id
) AS temp
WHERE rnk <= 3;
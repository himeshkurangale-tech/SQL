SELECT e1.name as Employee
FROM Employee e1
LEFT JOIN Employee e2
ON e1.managerId = e2.id
WHERE e1.salary > e2.salary;



-- Self JOIN ka use karke Employee table ko khud ke saath join karte hain, jahan employee ka `managerId` manager ke `id` se match hota hai,
-- phir `WHERE` condition se un employees ko find karte hain jinki salary unke manager se zyada hai.
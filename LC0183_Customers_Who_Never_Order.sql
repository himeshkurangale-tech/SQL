-- LC0183: Customers Who Never Order

-- Solution 1: LEFT JOIN + IS NULL
SELECT c.name AS Customers
FROM Customers c
LEFT JOIN Orders o
ON c.id = o.customerId
WHERE o.id IS NULL;


-- Solution 2: NOT IN using name
-- Caveat: Duplicate names may exclude customers who never ordered.
-- SELECT c.name AS Customers
-- FROM Customers c
-- WHERE c.name NOT IN (
--     SELECT c.name
--     FROM Customers c
--     INNER JOIN Orders o
--     ON c.id = o.customerId
-- );


-- Solution 3: NOT IN using ID
-- Fix: Unique IDs avoid duplicate-name issues.
-- SELECT c.name AS Customers
-- FROM Customers c
-- WHERE c.id NOT IN (
--     SELECT c.id
--     FROM Customers c
--     INNER JOIN Orders o
--     ON c.id = o.customerId
-- );


-- Solution 4: NOT EXISTS
-- Alternative: Checks absence of a matching order.
-- SELECT c.name AS Customers
-- FROM Customers c
-- WHERE NOT EXISTS (
--     SELECT 1
--     FROM Orders o
--     WHERE o.customerId = c.id
-- );
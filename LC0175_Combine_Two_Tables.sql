-- Write your MySQL query statement below

SELECT p.firstName,p.lastName,a.city,a.state 
FROM Person p 
LEFT JOIN Address a
On p.personId = a.personId


-- LEFT JOIN ka use karke Person table ke sabhi records ke saath matching Address table
-- ki city aur state retrieve karte hain; address match na hone par bhi person ka record
-- aata hai aur address columns NULL hote hain.
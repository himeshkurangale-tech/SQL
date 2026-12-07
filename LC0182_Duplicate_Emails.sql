SELECT email
FROM Person
GROUP BY email
HAVING COUNT(DISTINCT id) >1



-- GROUP BY same emails ko group karta hai, aur HAVING COUNT(*) > 1 sirf un email groups ko return karta hai jo table mein multiple times appear hote hain.
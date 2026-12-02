-- UNION aur UNION ALL SQL mein 2 ya zyada SELECT queries ke results ko combine karke ek result set banane ke liye use hote hain.

-- UNION dono queries ka data combine karta hai aur duplicate rows remove kar deta hai.
-- UNION ALL bhi dono queries ka data combine karta hai, lekin duplicates remove nahi karta.


-- Give me list of user/humans that are there inside the community.

SELECT first_name, last_name FROM employess;
SELECT first_name, last_name FROM customers;

-- Union all
SELECT first_name, last_name, 'employees' AS role FROM employess 
UNION
SELECT first_name, last_name, 'customer' AS role FROM customers;


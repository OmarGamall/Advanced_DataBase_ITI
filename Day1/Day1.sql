-- Script to change the database owner to SA
USE Books;
GO
-- Change the database owner to the standard system administrator account
ALTER AUTHORIZATION ON DATABASE::[Books] TO [sa];
GO
---------------------------------------------------------------------------------------------------------------------

-- Part 1: Retrieving Data (Questions 1 to 11 on Books Database)

-- Q1. Display Title ID , price , sales and revenue for each book (Title)in the books DB
-- Display titles by descending revenue
SELECT title_id, price, sales, (price * sales) AS Revenue
FROM titles
ORDER BY Revenue DESC;
GO

-- Q2. Display titles that generated more than $1 million in revenue
SELECT title_name, (price * sales) AS Revenue
FROM titles
WHERE (price * sales) > 1000000
ORDER BY title_name;
GO

-- Q3. Display the authors who live in New York State, Colorado, or San Francisco.
SELECT au_fname, au_lname, city, state
FROM authors
WHERE state IN ('NY', 'CO') OR city = 'San Francisco';
GO

-- Q4. display the authors who live outside the 212,415, and 303 area codes
SELECT au_fname, au_lname, phone
FROM authors
WHERE LEFT(phone, 3) NOT IN ('212', '415', '303');
GO

-- Q5. display the titles published in 2000
SELECT title_id, pubdate
FROM titles
WHERE YEAR(pubdate) = 2000;
GO

-- Q6. display the titles published on the first day of the year 2000, 2001, or 2002
SELECT title_id, pubdate
FROM titles
WHERE pubdate IN ('2000-01-01', '2001-01-01', '2002-01-01');
GO

-- Q7. Display the biographies whose (past or future) publication dates are known
SELECT title_id, type, pubdate
FROM titles
WHERE type = 'biography' AND pubdate IS NOT NULL;
GO

-- Q8. display the book old prices and discounte them by 10 percent
-- display prices after discount (new price)
SELECT title_id, price, 0.10 AS Discount, (price * 0.9) AS [New price]
FROM titles;
GO

-- Q9. display biographies by descending publication date.
SELECT 'Title ' + title_id + ' published on ' + CONVERT(varchar, pubdate, 23) AS [Biography publication dates]
FROM titles
WHERE type = 'biography' AND pubdate IS NOT NULL
ORDER BY pubdate DESC;
GO

-- Q10. Display all the authors named Klee Hull.
SELECT au_id, au_fname, au_lname
FROM authors
WHERE au_fname = 'Klee' AND au_lname = 'Hull';
GO

-- Q11. Display the first initial and last name of the authors from New York State and Colorado
SELECT LEFT(au_fname, 1) + '. ' + au_lname AS [Author name], state
FROM authors
WHERE state IN ('NY', 'CO');
GO

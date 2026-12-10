-- Challenge 1: Who have published what at where?
-- In this challenge you will write an SQL SELECT query that joins various tables to figure out what titles each author has published at which publishers. 
-- Your output should have at least the following columns:
SELECT
	au.au_id,
	au.au_lname,
	au.au_fname,
	t.title,
	pub.pub_name,
	pub.city,
	pub.state,
	pub.country
FROM authors AS au
JOIN titleauthor AS ta
	ON au.au_id = ta.au_id
JOIN titles AS t
	ON ta.title_id = t.title_id
JOIN publishers AS pub
	ON t.pub_id = pub.pub_id
ORDER BY
	au.au_lname,
	au.au_fname,
	t.title;

-- Challenge 2 - Who have published how many at where?
-- Elevating from your solution in Challenge 1, query how many titles each author has published at each publisher. 
-- Your output should look something like below:
SELECT
	au.au_id,
	au.au_lname,
	au.au_fname,
	pub.pub_name,
	COUNT(t.title_id) AS title_count 
FROM authors AS au
JOIN titleauthor AS ta
	ON au.au_id = ta.au_id
JOIN titles AS t
	ON ta.title_id = t.title_id
JOIN publishers AS pub
	ON t.pub_id = pub.pub_id
GROUP BY
	au.au_id,
	au.au_lname,
	au.au_fname,
	pub.pub_name
ORDER BY
	au.au_lname,
	au.au_fname,
	pub.pub_name;

	
-- Challenge 3 - Best Selling Authors 
-- Who are the top 3 authors who have sold the highest number of titles? Write a query to find out.
SELECT
    au.au_id AS "AUTHOR ID",
    au.au_lname AS "LAST NAME",
    au.au_fname AS "FIRST NAME",
    SUM(s.qty) AS "TOTAL"
FROM authors AS au
JOIN titleauthor AS ta
    ON au.au_id = ta.au_id
JOIN titles AS t
    ON ta.title_id = t.title_id
JOIN sales AS s
    ON t.title_id = s.title_id
GROUP BY
    au.au_id,
    au.au_lname,
    au.au_fname
ORDER BY
    "TOTAL" DESC
LIMIT 3;

-- Challenge 4 - Best Selling Authors Ranking
SELECT
    au.au_id AS "AUTHOR ID",
    au.au_lname AS "LAST NAME",
    au.au_fname AS "FIRST NAME",
    COALESCE(SUM(s.qty), 0) AS "TOTAL"
FROM authors AS au
LEFT JOIN titleauthor AS ta
    ON au.au_id = ta.au_id
LEFT JOIN titles AS t
    ON ta.title_id = t.title_id
LEFT JOIN sales AS s
    ON t.title_id = s.title_id
GROUP BY
    au.au_id,
    au.au_lname,
    au.au_fname
ORDER BY
    "TOTAL" DESC;

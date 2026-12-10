-- Lab: SQL Select


-- Challenge 1
--Write an SQL SELECT query that joins various tables to figure out what titles each author has published at which publishers.

SELECT 
			authors.au_id,
			authors.au_lname, 
			authors.au_fname,
			publishers.pub_name,
			titles.title
FROM authors
JOIN titleauthor
ON authors.au_id = titleauthor.au_id
JOIN titles
ON  titleauthor.title_id = titles.title_id
JOIN publishers
ON titles.pub_id = publishers.pub_id;


-- Challenge 2
--Elevating from your solution in Challenge 1, query how many titles each author has published at each publisher.

SELECT 
			authors.au_id,
			authors.au_lname, 
			authors.au_fname,
			publishers.pub_name,
			count(titles.title_id) AS count_title
FROM authors
JOIN titleauthor
ON authors.au_id = titleauthor.au_id
JOIN titles
ON  titleauthor.title_id = titles.title_id
JOIN publishers
ON titles.pub_id = publishers.pub_id
Group BY
			authors.au_id,
			authors.au_lname, 
			authors.au_fname,
			publishers.pub_name;

-- Challenge 3
-- Who are the top 3 authors who have sold the highest number of titles? Write a query to find out.

SELECT 
			authors.au_id,
			authors.au_lname, 
			authors.au_fname,
			SUM(sales.qty) AS total_sold
FROM authors
JOIN titleauthor
ON authors.au_id = titleauthor.au_id
JOIN sales
ON  sales.title_id = titleauthor.title_id
GROUP BY
			authors.au_id
ORDER BY total_sold DESC
LIMIT 3;


-- Challenge 4
--Now modify your solution in Challenge 3 so that the output will display all 23 authors instead of the top 3. Note that the authors who have sold 0 titles should also appear in your output (ideally display 0 instead of NULL as the TOTAL). Also order your results based on TOTAL from high to low.

SELECT 
			authors.au_id,
			authors.au_lname, 
			authors.au_fname,
			COALESCE(SUM(sales.qty), 0) AS total_sold
FROM authors
LEFT JOIN titleauthor
ON authors.au_id = titleauthor.au_id
LEFT JOIN sales
ON  sales.title_id = titleauthor.title_id
GROUP BY
			authors.au_id
ORDER BY total_sold DESC;











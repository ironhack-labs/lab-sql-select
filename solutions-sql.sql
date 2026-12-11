---CHALLENGE 1-------
SELECT
au.au_id, au.au_lname, au.au_fname,
tt.title,
pb.pub_name
FROM authors AS au
LEFT JOIN titleauthor as ta
ON au.au_id = ta.au_id
INNER JOIN titles AS tt
ON ta.title_id = tt.title_id
INNER JOIN publishers AS pb
ON tt.pub_id = pb.pub_id; 


SELECT au.au_id, 
au.au_lname, au.au_fname,
pb.pub_name,
COUNT(tt.title_id) as count_title
FROM authors AS au
LEFT JOIN titleauthor as ta
ON au.au_id = ta.au_id
INNER JOIN titles AS tt
ON ta.title_id = tt.title_id
INNER JOIN publishers AS pb
ON tt.pub_id = pb.pub_id
GROUP BY au.au_id, au.au_lname, au.au_fname,pb.pub_name
ORDER BY count_title DESC;

-----CHALLANGE 3------

SELECT
au.au_id,  au.au_lname, au.au_fname,
SUM(s.qty) AS total_sales
FROM authors AS au
LEFT JOIN titleauthor AS ta
ON au.au_id = ta.au_id
LEFT JOIN sales AS s
ON ta.title_id = s.title_id
GROUP BY au.au_id, au.au_lname, au.au_fname
ORDER BY total_sales DESC
LIMIT 3;

---CHALLENGE4----
SELECT
au.au_id,  au.au_lname, au.au_fname,
SUM(s.qty) AS total_sales
FROM authors AS au
LEFT JOIN titleauthor AS ta
ON au.au_id = ta.au_id
LEFT JOIN sales AS s
ON ta.title_id = s.title_id
GROUP BY au.au_id, au.au_lname, au.au_fname
ORDER BY total_sales DESC;
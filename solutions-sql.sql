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


SELECT 
	au.au_id AS 'AUTHOR ID',
	au.au_lname AS 'LAST NAME',
	au.au_fname AS 'FIRST NAME',
	pb.pub_name AS 'PUBLISHER',
	COUNT(tt.title_id) AS 'TITLE COUNT'
FROM authors AS au
LEFT JOIN titleauthor as ta
ON au.au_id = ta.au_id
INNER JOIN titles AS tt
ON ta.title_id = tt.title_id
INNER JOIN publishers AS pb
ON tt.pub_id = pb.pub_id
GROUP BY au.au_id, au.au_lname, au.au_fname,pb.pub_name
ORDER BY "TITLE COUNT" DESC;

-----CHALLANGE 3------

SELECT
au.au_id,  au.au_lname, au.au_fname,
tt.ytd_sales
AS total_sales
FROM authors AS au
LEFT JOIN titleauthor AS ta
ON au.au_id = ta.au_id
LEFT JOIN titles AS tt
ON ta.title_id = tt.title_id
GROUP BY au.au_id, au.au_lname, au.au_fname
ORDER BY tt.ytd_sales DESC
LIMIT 3;

---CHALLENGE4----
SELECT
au.au_id,  au.au_lname, au.au_fname,
COALESCE(SUM(tt.ytd_sales), 0) AS total_sales
FROM authors AS au
LEFT JOIN titleauthor AS ta
ON au.au_id = ta.au_id
LEFT JOIN titles AS tt
ON ta.title_id = tt.title_id
GROUP BY au.au_id, au.au_lname, au.au_fname
ORDER BY total_sales DESC


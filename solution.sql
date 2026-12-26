query 1:
select 
		a.au_id as "Author Id", 
		a.au_lname as "Last Name",
		t.title as "Title", p.pub_name as "Publisher"

from authors as a 
		inner join titleauthor as ta on a.au_id = ta.au_id
		inner join titles as t on ta.title_id= t.title_id
		inner join publishers as p on t.pub_id= p.pub_id;

Erklärung:
es gibt eine tabelle "authors" mit abkürzung "a" 
& eine zweite tabelle"titleauthor" mit abkürzung "ta"
AS: bennung der spalten 
INNER JOIN:
1. tabellen "author" & "titleauthor" verbindet  spalte "au_id" dadurch wird dem author seinen buch zugeordnet
2. tabellen "author" & "titles" verbindet spalte "title_id"
3. tabellen "author" & "publishers" verbindet spalte "pub_id"



query 2:


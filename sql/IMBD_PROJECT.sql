SELECT * FROM movies;
SELECT * FROM directors;
SELECT COUNT(*) FROM movies;

SELECT COUNT(*) FROM directors;

SELECT *
FROM directors
WHERE name IN ('James Cameron','Luc Besson','John Woo');



SELECT *
FROM directors
WHERE name LIKE 'S%';


SHOW DATABASES;


SELECT COUNT(*)
FROM directors
WHERE gender = 1;



SELECT name
FROM directors
WHERE gender = 1
LIMIT 1 OFFSET 9;


SELECT title,popularity
FROM movies
ORDER BY popularity DESC
LIMIT 3;



SELECT title,revenue
FROM movies
ORDER BY popularity DESC
LIMIT 3;


SELECT title,vote_average
FROM movies
WHERE release_date >= '2000-01-01'
ORDER BY vote_average DESC
LIMIT 1;




SELECT m.title
FROM movies m
JOIN directors d
ON m.director_id = d.id
WHERE d.name = 'Brenda Chapman';




SELECT m.title
FROM movies m
JOIN directors d
ON m.director_id = d.id
WHERE d.name = 'Brenda Chapman';



SELECT d.name, COUNT(*) AS total_movies
FROM movies m
JOIN directors d
ON m.director_id = d.id
GROUP BY d.name
ORDER BY total_movies DESC
LIMIT 1;



SELECT d.name, SUM(m.revenue) AS total_revenue
FROM movies m
JOIN directors d
ON m.director_id = d.id
GROUP BY d.name
ORDER BY total_revenue DESC
LIMIT 1;
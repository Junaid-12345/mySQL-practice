CREATE DATABASE dataville_video;
USE dataville_video;

CREATE TABLE movie_table(
movie_id INT NOT NULL AUTO_INCREMENT,
title VARCHAR(50),
rating CHAR(3),
drama CHAR(1),
comedy CHAR(1),
`action` CHAR(1),
gore CHAR(1),
scifi CHAR(1),
for_kids CHAR(1),
cartoon CHAR(1),
purchased DATE,
PRIMARY KEY(movie_id)
);

DESC movie_table;


INSERT INTO movie_table(title,rating,drama,comedy,`action`,gore,scifi,for_kids,cartoon,purchased)
VALUES
("Monsters, Inc.","G","F","T","F","F","F","T","T","2006-3-6"),
("The Godfather","R","F","F","T","T","F","F","F","2001-2-5"),
("Gone with the Wind","G","T","F","F","F","F","F","F","1999-11-20"),
("American Pie","R","F","T","F","F","F","F","F","2003-4-19"),
("Nightmare on Elm Street","R","F","F","T","T","F","F","F","2003-4-19"),
("Casablanca","PG","T","F","F","F","F","F","F","2001-2-5");

INSERT INTO movie_table(title,rating,drama,comedy,`action`,gore,scifi,for_kids,cartoon,purchased) 
VALUES("Big Adventure","PG","F","F","F","F","F","F","T","2005-2-27");
INSERT INTO movie_table(title,rating,drama,comedy,`action`,gore,scifi,for_kids,cartoon,purchased) 
VALUES("Paraskavedekatriaphobia","R","T","T","T","F","T","F","F","2000-6-10");
ALTER TABLE movie_table
ADD COLUMN category VARCHAR(50);

SELECT MAX(purchased)
FROM movie_table;
UPDATE movie_table SET category = "drama" WHERE drama = "T";
UPDATE movie_table SET category = "comedy" WHERE comedy = "T";
UPDATE movie_table SET category = "action" WHERE action = "T";
UPDATE movie_table SET category = "horror" WHERE gore = "T";
UPDATE movie_table SET category = "scifi" WHERE scifi = "T";
UPDATE movie_table SET category = "family" WHERE for_kids = "T";
UPDATE movie_table SET category = "family" WHERE cartoon = "T" AND rating = 'G';

ALTER TABLE movie_table 
ADD COLUMN age_bracket VARCHAR(30);

UPDATE movie_table SET age_bracket = 
CASE
	WHEN  LEFT(purchased,4) < 2000 THEN 'Old'
    ELSE 'Recent'
END;
ALTER TABLE movie_table
ADD COLUMN title_length INT;

UPDATE movie_table
SET title_length = LENGTH(title);

ALTER TABLE movie_table
ADD COLUMN length_checker VARCHAR(30);

UPDATE movie_table
SET length_checker =
CASE 
	WHEN title_length > (SELECT avg_length FROM (SELECT AVG(title_length) AS avg_len FROM movie_table) AS tmp) THEN 'TOO LONG'
    ELSE 'TOO SHORT'
END;

UPDATE movie_table
SET length_checker = 
    CASE
        WHEN title_length > (SELECT avg_len FROM (SELECT AVG(title_length) AS avg_len FROM movie_table) AS tmp)
        THEN 'TOO LONG'
        ELSE 'TOO SHORT'
    END;



UPDATE movie_table
SET category = 
CASE
	WHEN drama = 'T' AND  rating  = 'R' THEN 'drama-r' 
    WHEN comedy = 'T' AND  rating  = 'R' THEN 'comedy-r' 
    WHEN action = 'T' AND  rating  = 'R' THEN 'action-r' 
    WHEN gore = 'T' AND  rating  = 'R' THEN 'gore-r'
    WHEN scifi = 'T' AND  rating  = 'R' THEN 'scifi-r' 
END;

ALTER TABLE movie_table
DROP COLUMN drama,
DROP COLUMN comedy,
DROP COLUMN action,
DROP COLUMN gore,
DROP COLUMN scifi,
DROP COLUMN for_kids,
DROP COLUMN cartoon;

SELECT *
FROM movie_table;

SELECT title, category FROM movie_table WHERE title LIKE 'B%' AND category = 'family';



SELECT *
FROM movie_table
WHERE category = "family";
SELECT *
FROM movie_table
ORDER BY category,purchased,title





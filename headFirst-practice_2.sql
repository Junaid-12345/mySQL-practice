CREATE DATABASE drinks;
USE drinks;
CREATE TABLE easy_drinks(
drink_name VARCHAR(20) NOT NULL,
main VARCHAR(20) NOT NULL,
amount1 DEC(2,1) NOT NULL,
`second` VARCHAR(20) NOT NULL,
amount2 DEC(2,1) NOT NULL,
directions VARCHAR(100)
);

INSERT INTO easy_drinks VALUES(
'Blackthorn','tonic water',1.5,'pineapple juice',1,'stir with ice, strain into cocktail glass with 
lemon twist'
);
INSERT INTO easy_drinks VALUES(
'Blue Moon','soda',1.5,'blueberry juice',.75,'stir with ice, strain into cocktail glass with 
lemon twist'
);
INSERT INTO easy_drinks VALUES(
'Oh My Gosh','peach nectar',1,'pineapple juice',1,'stir with ice, strain into shot glass'
);
INSERT INTO easy_drinks VALUES(
'Lime Fizz','Sprite',1.5,'lime juice',.75,'stir with ice, strain into cocktail glass'
);
INSERT INTO easy_drinks VALUES(
'Kiss on the Lips','cherry juice',2,'apricot nectar',7,'serve over ice with straw'
);
INSERT INTO easy_drinks VALUES(
'Hot Gold','peach nectar',3,'orange juice',6,'pour hot orange juice in mug and add 
peach nectar'
);
INSERT INTO easy_drinks VALUES(
'Lone Tree','soda',1.5,'cherry juice',.75,'stir with ice, strain into cocktail glass'
);
INSERT INTO easy_drinks VALUES(
'Greyhound','soda',1.5,'grapefruit juice',5,'stir with ice, serve over ice, stir well'
);
INSERT INTO easy_drinks VALUES(
'Indian Summer','apple juice',2,'hot tea',6,'add juice to mug and top off with hot tea'
);
INSERT INTO easy_drinks VALUES(
'Bull Frog','iced tea',1.5,'lemonade',5,'serve over ice with lime slice'
);
INSERT INTO easy_drinks VALUES(
'Soda and It','Soda',2,'grape juice',1,'shake in cocktail glass, no ice'
);

SELECT *
FROM easy_drinks
WHERE amount1 = 1.5;

SELECT *
FROM my_contacts_v2;
DESC my_contacts_v2;
INSERT INTO my_contacts_v2 VALUES
(
	'Funyon',
    'Steve',
    'steve@onionflavoredrings.com',
    'M',
    '1970-04-01',
    'Punk',
    'Grover''s Mill,NJ',
    'Single',
    'smashing the state,compatriots, 
	guitar players'
);
USE drinks;
SELECT *
FROM easy_drinks;

CREATE DATABASE drinks_2;
USE drinks_2;
CREATE TABLE easy_drinks_2
(
drink_name VARCHAR(20) NOT NULL,
main VARCHAR(20) NOT NULL,
amount1 DEC(2,1) NOT NULL,
`second` VARCHAR(20) NOT NULL,
amount2 DEC(2,1) NOT NULL,
directions VARCHAR(100)
);
INSERT INTO easy_drinks_2 
VALUES('Blackthorn','tonic water',1.5,'pineapple juice',1.0,'stir with ice, strain into cocktail glass with 
 lemon twist'),
 ('Blue Moon','soda',1.5,'blueberry juice',0.8,'stir with ice, strain into cocktail glass with 
 lemon twist'),
 ('Oh My Gosh','peach nectar',1.0,'pineapple juice',1.0,'stir with ice, strain into shot glass'),
 ('Oh My Gosh','peach nectar',1.0,'pineapple juice',1.0,'stir with ice, strain into shot glass');
 
SELECT *
FROM easy_drinks;
DROP TABLE drink_info;
CREATE TABLE drink_info
(
drink_name VARCHAR(30),
cost DEC(2,1),
carbs DEC(3,1),
color VARCHAR(20),
ice VARCHAR(1),
calories INT
);
SELECT *
FROM clown_info;
SHOW CREATE TABLE clown_info;
CREATE TABLE `clown_info` (
   `name` varchar(30) DEFAULT NULL,
   `last_seen` varchar(30) DEFAULT NULL,
   `apperance` varchar(60) DEFAULT NULL,
   `activities` varchar(100) DEFAULT NULL
 ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO drink_info VALUES
('Blackthorn',3,8.4,'yellow','Y',33),
('Blue Moon',2.5,3.2,'blue','Y',12),
('Oh My Gosh',3.5,8.6,'orange','Y',35),
('Lime Fizz',2.5,5.4,'green','Y',24),
('Kiss on the Lips',5.5,42.5,'purple','Y',170),
('Hot Gold',3.2,32.1,'orange','N','135'),
('Lone Tree',3.6,4.2,'red','Y',17),
('Greyhound',4,14,'gold','Y',50),
('Indian Summer',2.8,7.2,'brown','N',30),
('Bull Frog',2.6,21.5,'tan','Y',80),
('Soda and It',3.8,4.7,'red','N',19);
SELECT *
FROM drink_info;

SHOW INDEX FROM clown_info;
DESC clown_info;
SHOW CREATE TABLE clown_info;

CREATE TABLE your_table(
id INT NOT NULL  AUTO_INCREMENT,
first_name VARCHAR(30),
last_name VARCHAR(30),
PRIMARY KEY(id)
);


INSERT INTO your_table (id, first_name, last_name) 
VALUES (NULL, 'Marcia', 'Brady');
SELECT *
FROM clown_info;
ALTER TABLE clown_info
ADD COLUMN clown_id INT NOT NULL AUTO_INCREMENT;
DELETE
FROM your_table WHERE id > 1;
INSERT INTO your_table (id, first_name, last_name) 
VALUES (1, 'Jan', 'Brady');
INSERT INTO your_table 
VALUES (2, 'Bobby', 'Brady');
INSERT INTO your_table (first_name, last_name) 
VALUES ('Cindy', 'Brady');
INSERT INTO your_table (id, first_name, last_name) 
VALUES (99, 'Peter', 'Brady')
 -- -------------------------------------------------------------------------------------------------------------------
 
CREATE DATABASE clown_tracking;
USE clown_tracking;
CREATE TABLE clown_info (
	`name` VARCHAR(30),
	last_seen VARCHAR(30),
	apperance VARCHAR(60),
	activities VARCHAR(100)
);
INSERT INTO clown_info
VALUES
('Elsie','Cherry Hill Senior Center','F, red hair, green dress, huge feet','balloons, little car'),
('Pickles','Jack Green''s party','Jack Green''s party','mime'),
('Snuggles','Ball‑Mart','F, yellow shirt, baggy red pants','horn, umbrella'),
('Mr. Hobo','BG Circus','M, cigar, black hair, tiny hat','violin'),
('Clarabelle','Belmont Senior Center','F, pink hair, huge flower, blue dress','yelling, dancing'),
('Scooter','Oakland Hospital','M, blue hair, red suit, huge nose','balloons'),
('Zippo','Millstone Mall','F, orange suit, baggy pants','dancing'),
('babe','Earl’s Autos','F, all pink and sparkly','balancing, little car'),
('Bonzo','','M, in drag, polka dotted dress','inging, dancing'),
('Sniffles','Tracy''s','M, green and purple suit, pointy nose','');
INSERT INTO clown_info 
VALUES
('Zippo','Millstone Mall','F, orange suit, baggy pants','singing'),
('Snuggles','Ball‑Mart','F, yellow shirt, baggy blue pants','horn, umbrella'),
('Bonzo','Dickson Pack','M, in drag, polka dotted dress','inging, dancing'),
('Sniffles','Tracy''s','M, green and purple suit, pointy nose',' climbing into tiny car'),
('Mr. Hobo','Party for Eric grey','M, cigar, black hair, tiny hat');
SELECT activities,TRIM(activities)
FROM clown_info;
SELECT *
FROM clown_info WHERE activities LIKE 'ing%';
UPDATE clown_info SET activities = TRIM(activities);

SELECT * FROM clown_info
WHERE name  =  'clarabelle';

DELETE FROM clown_info
WHERE name  =  'clarabelle';

INSERT INTO clown_info 
VALUES('Clarabelle','Belmont Senior Center','F,pink hair,huge flower, blue dress', 'dancing');

SELECT * FROM clown_info
ORDER BY name;

UPDATE clown_info
SET  last_seen  = 'Cherry Hill Senior Center', name = 'elsie'
WHERE name = 'else';

DELETE FROM clown_info 
WHERE (apperance  = 'F, yellow shirt, baggy red pants' AND name = 'snuggles')
OR (name = 'mr. hobo'  AND  last_seen = 'BG Circus')
OR (name = 'zippo' AND activities = 'dancing')
OR (name = 'bonzo' AND last_seen='')
OR (name  = 'sniffles' AND activities ='');

UPDATE clown_info
SET name = 'Elsie' WHERE name  = 'elsie'
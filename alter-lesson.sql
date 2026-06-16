CREATE DATABASE dataville_alterations;
USE dataville_alterations;

CREATE TABLE projekts 
(
`number` INT NOT NULL AUTO_INCREMENT,
desciptionofproj VARCHAR(30),
contractoronjob VARCHAR(20),
PRIMARY KEY(`number`)
);

INSERT INTO projekts(desciptionofproj,contractoronjob) VALUES
("kitchen remodel","Valdez"),
("wood floor installation","Keller"),
("roofing","Jackson");

SELECT *
FROM projekts;

ALTER TABLE projekts
RENAME TO project_list;

SELECT *
FROM project_list;

ALTER TABLE project_list
CHANGE COLUMN proj_id proj_id INT NOT NULL,
DROP PRIMARY KEY;

DESC project_list;

ALTER TABLE project_list
CHANGE COLUMN desciptionofproj proj_desc VARCHAR(100),
CHANGE COLUMN contractoronjob con_name VARCHAR(30);

ALTER TABLE project_list
CHANGE COLUMN proj_id proj_id INT NOT NULL AUTO_INCREMENT,
ADD PRIMARY KEY(proj_id);

ALTER TABLE project_list
MODIFY COLUMN proj_desc VARCHAR(100) AFTER con_name;

ALTER TABLE project_list
DROP COLUMN start_date;

DESC project_list;
SELECT *
FROM dataville_alterations.project_list;

ALTER TABLE project_list
ADD COLUMN con_phone VARCHAR(10),
ADD COLUMN start_date DATE,
ADD COLUMN est_cost DECIMAL(7,2);

CREATE TABLE hooptie
(
color VARCHAR(20),
`year` VARCHAR(4),
make VARCHAR(20),
me VARCHAR(20),
howmuch DEC(10,4)
);

INSERT INTO hooptie
VALUES
('silver',1998,'Porsche','Boxter','17992.540'),
(NULL, 2000,'Jaguar','XL',15995),
('red',2002,'Cadillac','Escalade','40215.9');

ALTER TABLE hooptie
ADD COLUMN car_id INT NOT NULL AUTO_INCREMENT,
ADD PRIMARY KEY(car_id);

ALTER TABLE hoopTie
MODIFY COLUMN car_id INT FIRST;
ALTER TABLE hooptie
RENAME TO car_table;

ALTER TABLE car_table
ADD COLUMN VIM VARCHAR(20);

DELETE FROM hooptie
WHERE car_id = 2;

SELECT *
FROM car_table;

UPDATE car_table
SET VIM  = 'RNKLK66N33G213481' WHERE car_id = 1;
UPDATE car_table
SET VIM  = 'SAEDA44B175B04113' WHERE car_id = 2;
UPDATE car_table
SET VIM  = '3GYEK63NT2G280668' WHERE car_id = 3;
DESC car_table;
ALTER TABLE car_table
CHANGE COLUMN VIM VIN VARCHAR(20);
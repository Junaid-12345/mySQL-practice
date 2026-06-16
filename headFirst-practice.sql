CREATE DATABASE gregs_list;
USE gregs_list;
CREATE TABLE doughnut_list(
	doughnut_name VARCHAR(10),
    doughtnut_type VARCHAR(8)
);

-- DESC doughnut_list;
-- DROP TABLE my_contacts;
CREATE TABLE my_contacts
(
	last_name VARCHAR(20),
    first_name VARCHAR(20),
    email VARCHAR(50),
    birthday DATE,
    gender CHAR(1),
    profession VARCHAR(30),
    location VARCHAR(50),
    `status` VARCHAR(15),
    interest VARCHAR(50),
    seeking VARCHAR(70)
);
-- DESC my_contacts;
INSERT INTO my_contacts
(last_name,first_name,email,birthday,gender,profession,location,`status`,interest,seeking)VALUES
('Junaid',
'Abdul-rahman',
'junaidabdulrahman627@gmail.com',
'2005-5-VALUE',
'M',
'student',
'Lagos Epe',
'single',
'learning,anime',
'$$FUNNDz'
);
INSERT INTO my_contacts
VALUES('Anderson', 'Jillian', 'jill_anderson@
breakneckpizza.net','1980-09-05', 'F', 
'Technical Writer', 'Palo Alto, CA', 'Single', 
'Kayaking, Reptiles', 'Relationship, Friends'); 

SELECT *
FROM my_contacts;

INSERT INTO my_contacts(first_name,email,profession,location)
VALUES('Pat','patpost@breakneckpizza.net','Postal 
Worker','Princeton, NJ');

CREATE TABLE my_contacts_v2(
last_name VARCHAR(30) NOT NULL,
first_name VARCHAR(30) NOT NULL,
email VARCHAR(50) NOT NULL,
gender CHAR(1) NOT NULL,
birthday DATE NOT NULL,
profession VARCHAR(30) NOT NULL,
location VARCHAR(50) NOT NULL,
interest VARCHAR(50) NOT NULL,
seeking VARCHAR(50) NOT NULL
);

CREATE TABLE doughnut_list_v2
(
doughnut_name VARCHAR(20) NOT NULL,
doughnut_type VARCHAR(20) NOT NULL,
doughtnut_cost DEC(3,2) NOT NULL DEFAULT 1.00
);

INSERT INTO doughnut_list_v2
VALUES('Blooberry','filled','2.00');
INSERT INTO doughnut_list_v2 (doughnut_name,doughnut_type) 
VALUES('Cinnamondo','ring');
INSERT INTO doughnut_list_v2 (doughnut_name,doughnut_type) 
VALUES('Rockstar','cruller');
INSERT INTO doughnut_list_v2 (doughnut_name,doughnut_type) 
VALUES('Carameller','cruller');
INSERT INTO doughnut_list_v2
VALUES('Appleblush','filled','1.40');

SELECT *
FROM doughnut_list_v2
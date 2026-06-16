DROP TABLE IF EXISTS my_matarials_db.data;

CREATE TABLE my_matarials_db.data (
    Std            TEXT,
    ID             TEXT,
    Material       TEXT,
    Heat_treatment TEXT,
    Su             DOUBLE,
    Sy             DOUBLE,
    A5             DOUBLE,
    Bhn            DOUBLE,
    E              DOUBLE,
    G              DOUBLE,
    mu             DOUBLE,
    Ro             DOUBLE,
    pH             DOUBLE,
    Descr          TEXT,
    HV             DOUBLE
);

LOAD DATA INFILE 'C:/Users/dell/Documents/mySQL-practice/Data.csv'
INTO TABLE my_matarials_db.data
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(Std, ID, Material, Heat_treatment, Su, Sy, A5, Bhn, E, G, mu, Ro, pH, Descr, HV);


LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/data.csv'
INTO TABLE metals
FIELDS TERMINATED BY ','
IGNORE 1 ROWS;

SELECT *
FROM data;
SELECT COUNT(*) FROM my_matarials_db.data;


SHOW VARIABLES LIKE 'secure_file_priv';
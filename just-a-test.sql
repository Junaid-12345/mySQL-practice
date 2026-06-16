CREATE TABLE my_matarials_db.materials_data (
    Std            VARCHAR(10),
    ID             VARCHAR(50),
    Material       VARCHAR(100),
    Heat_treatment VARCHAR(100),
    Su             DOUBLE NULL,
    Sy             DOUBLE NULL,
    A5             DOUBLE NULL,
    Bhn            DOUBLE NULL,
    E              DOUBLE NULL,
    G              DOUBLE NULL,
    mu             DOUBLE NULL,
    Ro             DOUBLE NULL,
    pH             DOUBLE NULL,
    Descr          TEXT,
    HV             DOUBLE NULL
);

TRUNCATE TABLE my_matarials_db.materials_data;

SELECT *
FROM materials_data;
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/data.csv'
INTO TABLE my_matarials_db.materials_data
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(Std, ID, Material, Heat_treatment, Su, Sy, A5, Bhn, E, G, mu, Ro, pH, Descr, HV);

SELECT COUNT(*) FROM my_matarials_db.materials_data;
SELECT * FROM my_matarials_db.materials_data ORDER BY id;
-- Should return 1553

SELECT material
FROM my_matarials_db.materials_data
GROUP BY material;
SELECT *
FROM layoffs;

-- TASKS--
-- 1. Remove duplicates
-- 2. Standardize the Data
-- 3. Null values or blank values
-- 4. Remove any columns
CREATE TABLE layoffs_staging
LIKE layoffs;

SELECT *
FROM layoffs_staging;
SELECT *,
ROW_NUMBER() OVER(PARTITION BY company,location,industry,`date`,percentage_laid_off) AS row_num
FROM layoffs_staging;
WITH duplicate_cte AS
(
SELECT *,
ROW_NUMBER() OVER(PARTITION BY company,location,industry,`date`,percentage_laid_off,funds_raised_millions,country,stage,total_laid_off) AS row_num
FROM layoffs_staging
)
SELECT *
FROM duplicate_cte WHERE row_num > 1;
/*i could have deleted duplicates using 
DELETE *
FROM duplicate_cte WHERE row_num > 1;
but unfortunately CTE's can't perform an update operation ona table
so we do this instead */ 
SELECT *
FROM layoffs_staging
WHERE company = 'yahoo';

/*
CREATE TABLE `layoffs_staging2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `row_num` int,
  `funds_raised_millions` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

SELECT *
FROM layoffs_staging2;
INSERT INTO layoffs_staging2
SELECT *,
ROW_NUMBER() OVER(PARTITION BY company,location,industry,`date`,percentage_laid_off) AS row_num
FROM layoffs_staging;

SELECT *
FROM layoffs_staging2 WHERE row_num > 1;*/

-- DROP TABLE layoffs_staging2;
CREATE TABLE `layoffs_staging2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  row_num int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
INSERT INTO layoffs_staging2
SELECT *,
ROW_NUMBER() OVER(PARTITION BY company,location,industry,`date`,percentage_laid_off,funds_raised_millions,country,stage,total_laid_off) AS row_num
FROM layoffs_staging;

DELETE
FROM layoffs_staging2
WHERE row_num > 1;
SELECT *
FROM layoffs_staging2
WHERE company = 'yahoo';
-- i sucessfully removed duplicate data
-- company field has lots of spacings
SELECT company,TRIM(company)
FROM layoffs_staging2;
-- fixed the spacings
UPDATE layoffs_staging2 SET company = TRIM(company);
-- NEW: ORDER BY 1 = ORDER BY industry 
SELECT DISTINCT industry FROM layoffs_staging2 ORDER BY 1;
SELECT * FROM 
layoffs_staging2;
-- industry field has needless crypto groupings crypto,crypto currency, cryptoCurrency
SELECT *
FROM layoffs_staging2
WHERE industry LIKE '%crypto%';

-- FIX: i grouped them into crypto
UPDATE layoffs_staging2
SET industry  = 'Crypto'
WHERE industry LIKE 'crypto%';

-- now lets check the location field to check for errors
-- i didn't find any error
SELECT DISTINCT location FROM layoffs_staging2 ORDER BY 1;

-- now lets check the COUNTRY field to check for errors
-- just 1 USA has period
SELECT DISTINCT country FROM layoffs_staging2 ORDER BY 1;
SELECT * FROM layoffs_staging2 WHERE country = 'united states.';
UPDATE layoffs_staging2 SET country  = 'United States' WHERE country = 'United States.';
-- UPDATE layoffs_staging2 SET country = TRIM(TRAILING '.' FROM COUNTRY) WHERE country = 'United States%';

DESC layoffs_staging2;
-- ERROR: date data type is text instead of date
SELECT str_to_date(`date`,'%m/%d/%Y') FROM layoffs_staging2;
UPDATE layoffs_staging2 SET `date` = str_to_date(`date`,'%m/%d/%Y');
-- FIX
SELECT `date` FROM layoffs_staging2;
ALTER TABLE layoffs_staging2 MODIFY COLUMN `date` DATE;

-- Lets deal with the null and empty spaces
-- this row is pretty useless if both total_laid_off and total_laid_off is NULL
SELECT *
FROM layoffs_staging2
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;
-- so lets try to populate the empty records
SELECT *
FROM layoffs_staging2 WHERE industry IS NULL OR  industry = '';
/*
Airbnb -- Travel
Bally's Interactive -- ??
Carvana -- Transportation
Juul -- Consumer
*/
SELECT *
FROM layoffs_staging2 WHERE company LIKE 'Juul%';

SELECT *
FROM layoffs_staging2;

SELECT t1.industry,t2.industry
FROM layoffs_staging2 t1
INNER JOIN layoffs_staging2 t2
	ON t1.company = t2.company
WHERE (t1.industry IS NULL OR t1.industry = '')
AND t2.industry IS NOT NULL;

SELECT *
FROM layoffs_staging2 WHERE
company = '100 thieves';

UPDATE layoffs_staging2 t1
JOIN layoffs_staging2 t2
	ON t1.company = t2.company
SET t1.industry = t2.industry
WHERE (t1.industry IS NULL OR t1.industry = '')
AND t2.industry IS NOT NULL;

UPDATE layoffs_staging2
SET industry = NULL 
WHERE industry  = '';

SELECT  * FROM  layoffs_staging2
WHERE total_laid_off IS NULL 
AND percentage_laid_off IS  NULL;
DELETE FROM layoffs_staging2
WHERE total_laid_off IS NULL 
AND percentage_laid_off IS  NULL;

SELECT *
FROM layoffs_staging2;

-- Exploratory data analytics
SELECT *
FROM layoffs_staging2
WHERE total_laid_off =  (SELECT MAX(total_laid_off) FROM layoffs_staging2);

SELECT *
FROM layoffs_staging2
WHERE percentage_laid_off = 1
ORDER BY total_laid_off DESC;

SELECT stage, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY stage
ORDER BY 2 DESC;

SELECT SUBSTRING(`date`,1,7)  AS `MONTH`, SUM(total_laid_off)
FROM layoffs_staging2
WHERE SUBSTRING(`date`,1,7) IS NOT NULL
GROUP BY MONTH
ORDER BY 1 ASC;

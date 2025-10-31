-- DATA CLEANING 


SELECT * 
FROM layoffs;

-- 1. REMOVE DUPLICATES 
-- 2. STANDARDIZE THE DATA 
-- 3. NULL VALUES OR BLANK VALUES 
-- 4. REMOVE UNNCESSARY COLUMNS OR ROWS 



CREATE TABLE layoffs_staging
LIKE layoffs;


SELECT *
FROM layoffs_staging;

INSERT layoffs_staging
SELECT * 
FROM layoffs;


SELECT * ,
 ROW_NUMBER() OVER(
PARTITION BY company , location,  industry, total_laid_off, percentage_laid_off, `date`, stage, 
 country, funds_raised_millions) AS row_num
FROM layoffs_staging;

WITH duplicate_cte AS 
(SELECT * ,
ROW_NUMBER() OVER
(PARTITION BY company, location, industry , total_laid_off, `date`, stage,
 country, funds_raised_millions ) AS row_num
FROM layoffs_staging
)
SELECT * 
FROM duplicate_cte
WHERE row_num > 1;


SELECT *
FROM layoffs_staging
WHERE company= 'Ada';

WITH duplicate_cte AS 
(SELECT * ,
ROW_NUMBER() OVER
(PARTITION BY company, location, industry , total_laid_off, `date`, stage,
 country, funds_raised_millions ) AS row_num
FROM layoffs_staging
)
SELECT * 
FROM duplicate_cte
WHERE row_num > 1 ;SELECT * ,
ROW_NUMBER() OVER
(PARTITION BY company, location, industry , total_laid_off, `date`, stage,
 country, funds_raised_millions ) AS row_num
FROM layoffs_staging

CREATE TABLE `layoffs_staging3` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` INT
  
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

SELECT * 
FROM layoffS_staging3;

INSERT INTO layoffs_staging3
SELECT * ,
ROW_NUMBER() OVER
(PARTITION BY company, location, industry , total_laid_off, `date`, stage,
 country, funds_raised_millions ) AS row_num
FROM layoffs_staging;

SELECT * 
FROM layoffs_staging
WHERE row_num > 1 ;

DELETE 
FROM layoffs_staging3
WHERE row_num > 1;  

SELECT *
FROM layoffs_staging3
WHERE row_num > 1;

-- STANDARDIZING 

SELECT company, (TRIM(company))
FROM layoffs_staging3 


UPDATE layoffs_staging3
SET company=TRIM(company);

SELECT * 
FROM layoffs_staging3
WHERE industry LIKE 'Crypto%'
;

UPDATE layoffs_staging3
SET Industry= 'Crypto'
WHERE Industry LIKE 'Crypto';

SELECT *
FROM layoffs_staging3
WHERE Industry= 'Crypto';

SELECT `date`,
STR_TO_DATE(`date`, '%m/%d/%Y')
FROM layoffs_staging3;

UPDATE layoffs_staging3
SET `DATE`= STR_TO_DATE(`date`, '%m/%d/%Y')
;

SELECT `date`
FROM layoffs_staging3;

 ALTER TABLE layoffs_staging3
 MODIFY COLUMN `date` DATE;
 
 SELECT Industry
FROM layoffs_staging3
WHERE Industry='Finance';

SELECT *
FROM layoffs_staging3
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;

SELECT *
FROM layoffs_staging3
WHERE industry IS NULL
OR industry='' ;

SELECT *
FROM layoffs_staging3
WHERE company LIKE 'Bally%';

 SELECT t1.industry , t2.industry

FROM layoffs_staging3 t1
JOIN layoffs_staging3 t2
	ON t1.company = t2.company
WHERE (t1.indut1stry IS NULL OR t1.industry = '')
AND t2.industry IS NOT NULL;

 SELECT t3.industry , t4.industry
FROM layoffs_staging3 t3
JOIN layoffs_staging3 t4
	ON t3.company = t4.company
WHERE (t3.industry IS NULL OR t3.industry = '')
AND t4.industry IS NOT NULL;

UPDATE layoffs_staging3
SET industry = NULL
WHERE industry = '';

UPDATE layoffs_staging3 t1
JOIN layoffs_staging3 t2
	ON t1.company = t2.company
SET t1.industry = t2.industry
WHERE t1.industry IS NULL 
AND t2.industry IS NOT NULL;

ALTER TABLE layoffs_staging3
DROP COLUMN row_num;

SELECT * 
FROM layoffs_staging3;













 
  









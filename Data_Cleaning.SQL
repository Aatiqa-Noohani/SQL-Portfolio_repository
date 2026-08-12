#------DATA CLEANING 

SELECT * FROM 
layoffs;

CREATE table layoffs_staging 
like layoffs;
 
SELECT * FROM 
layoffs_staging ;

INSERT layoffs_staging 
SELECT * 
from 
layoffs;

# find duplicates 
SELECT * ,
ROW_NUMBER() OVER(
PARTITION BY company , industry, total_laid_off,`date`) AS row_num
FROM layoffs_staging;

WITH duplicate_cte AS (
SELECT *,
ROW_NUMBER() OVER(
PARTITION BY company ,location , industry, total_laid_off,`date`,stage ,country,funds_raised_millions) AS row_num
FROM layoffs_staging
)
select * 
from 
duplicate_cte
WHERE row_num > 1;

SELECT * FROM 
layoffs_staging
WHERE company="Casper" ;

WITH duplicate_cte AS (
SELECT *,
ROW_NUMBER() OVER(
PARTITION BY company ,location , industry, total_laid_off,`date`,stage ,country,funds_raised_millions) AS row_num
FROM layoffs_staging
)
DELETE  
from 
duplicate_cte
WHERE row_num > 1;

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
  `row_num` INT 
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

SELECT * FROM 
layoffs_staging2;
INSERT INTO layoffs_staging2
SELECT *,
ROW_NUMBER() OVER(
PARTITION BY company ,location , industry, total_laid_off,`date`,stage ,country,funds_raised_millions) AS row_num
FROM layoffs_staging;

SELECT * FROM 
layoffs_staging2
WHERE row_num > 1;

DELETE 
FROM 
layoffs_staging2
WHERE row_num > 1;

#---- STANDARDIZING DATA 
SELECT company,(TRIM(Company))
from layoffs_staging2;

UPDATE layoffs_staging2
set company =TRIM(Company);

SELECT distinct industry
from layoffs_staging2
;

UPDATE layoffs_staging
SET industry ="Crypto"
WHERE industry LIKE "Crypto%";

SELECT*
from layoffs_staging2
WHERE country LIKE "United States%"
order by 1;

SELECT DISTINCT country, TRIM(TRAILING "."  FROM  country )
from layoffs_staging2
order by 1;

select *
from 
layoffs_staging2;

SELECT `date`
from layoffs_staging2;

UPDATE layoffs_staging2
SET `date`= STR_TO_DATE(`date`, '%m/%d/%Y' );

ALTER TABLE layoffs_staging2
MODIFY COLUMN  `date` DATE ;

update layoffs_staging2
SET country =TRIM(TRAILING '.' FROM  country)
where country like 'United States%';

SELECT * FROM 
layoffs_staging2
WHERE industry is NULL;

select t1.industry,t2.industry 
from layoffs_staging2 AS t1 
join layoffs_staging2 AS t2
     ON  t1.company=t2.company 
WHERE (t1.industry is NULL or t1.industry ='');

UPDATE layoffs_staging2 t1 
join layoffs_staging2 t2
 ON  t1.company=t2.company 
SET t1.industry=t2.industry 
WHERE t1.industry is NULL 
AND t2.industry is not NULL ;

select * from 
layoffs_staging2  
WHERE company ='airbnb';

update layoffs_staging2
SET industry = NULL 
where industry = '';



SELECT * FROM 
layoffs_staging2
where industry is NULL 
OR industry = ''
order by 1;

select * from 
layoffs_staging2
WHERE total_laid_off is NULL 
AND percentage_laid_off is 	Null ;

DELETE from 
layoffs_staging2
WHERE total_laid_off is NULL 
AND percentage_laid_off is 	Null ;

select * from 
layoffs_staging2;

select * from 
layoffs_staging2 
WHERE industry = '';

ALTER TABLE layoffs_staging2
DROP COLUMN row_num ;


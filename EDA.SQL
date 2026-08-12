# ------ Exporatory Data Analysis -------

SELECT * 
FROM layoffs_staging2 ;

SELECT MAX(total_laid_off),MAX( percentage_laid_off)
FROM layoffs_staging2 ;

select * 
from layoffs_staging2
WHERE percentage_laid_off = 1
ORDER BY funds_raised_millions desc;

SELECT company , sum(total_laid_off)
from layoffs_staging2
GROUP BY company 
ORDER BY 2 desc;

SELECT  MIN(`date`), MAX(`date`)
from layoffs_staging2;

SELECT YEAR(`date`) , sum(total_laid_off)
from layoffs_staging2
GROUP BY YEAR(`date`)
ORDER BY 1 desc;

SELECT Stage , sum(total_laid_off)
from layoffs_staging2
GROUP BY Stage
ORDER BY 2 desc;

SELECT company , AVG(percentage_laid_off)
from layoffs_staging2
GROUP BY company 
ORDER BY 2 desc;

SELECT Substring(`date`,1,7) AS `MONTH`,sum(total_laid_off)
from layoffs_staging2
WHERE Substring(`date`,1,7) IS NOT NULL
GROUP BY `MONTH`
ORDER BY 1 ASC
;

WITH Rolling_Total AS
(
    SELECT 
        SUBSTRING(`date`, 1, 7) AS MONTH,
        SUM(total_laid_off) AS total_off
    FROM layoffs_staging2
    WHERE SUBSTRING(`date`, 1, 7) IS NOT NULL
    GROUP BY MONTH
    ORDER BY 1 ASC
)
SELECT `MONTH`,total_off
,SUM(total_off) OVER( order by `MONTH`) AS rolling_total
FROM Rolling_Total;

SELECT company , sum(total_laid_off)
from layoffs_staging2
GROUP BY company 
ORDER BY 2 desc;

SELECT company, YEAR(`date`),sum(total_laid_off)
from layoffs_staging2
GROUP BY company ,YEAR(`date`)
ORDER BY 3 DESC;

with  company_year (company, years,total_laid_off) AS
(
SELECT company, YEAR(`date`),sum(total_laid_off)
from layoffs_staging2
GROUP BY company ,YEAR(`date`)
),company_year_rank AS
(SELECT *, 
DENSE_RANK() OVER (PARTITION BY years ORDER BY total_laid_off DESC) AS  Ranking
from Company_Year
WHERE years is NOT NULL
ORDER BY Ranking  ASC
) 
select *from 
company_year_rank
where Ranking <= 5
;



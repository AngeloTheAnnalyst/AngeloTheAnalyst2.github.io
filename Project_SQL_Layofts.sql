-- Data Cleaning --


Select * 
From layoffs;

-- 1. Remove Duplicates 
-- 1. Standardize The Data
-- 3. Null Values or Blanks Values
-- 4. Remove any Columns


Create Table layoffs_staging
like layoffs;

Insert layoffs_staging
Select * 
From layoffs;

-- 1.Remove Duplicates

Select * 
From layoffs_staging;

Select *,
Row_Number() Over(Partition By Company, Industry, Total_laid_off, 'Date') As row_num
From layoffs_staging;

With duplicate_cte as 
(
Select *,
Row_Number() Over(Partition By Company, Location, Industry, Total_laid_off, 'Date', Stage, Country, funds_raised_millions) As row_num
From layoffs_staging
)
Select * 
from duplicate_cte
where row_num > 1 ;

select * 
from layoffs_staging
where company = 'Casper';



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
  `row_num` int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


Select * 
from layoffs_staging2
;

insert into layoffs_staging2
Select *,
Row_Number() Over(Partition By Company, Location, Industry, Total_laid_off, 'Date', Stage, Country, funds_raised_millions) As row_num
From layoffs_staging;

Select * 
from layoffs_staging2
where row_num > 1;

SET SQL_SAFE_UPDATES = 0;
DELETE 
from layoffs_staging2
where row_num > 1;

select *
from layoffs_staging2;




-- Standardizing Data --

Select company, trim(company)
from layoffs_staging2;

UPDATE layoffs_staging2
set company = trim(company);

Select distinct Industry
from layoffs_staging2
order by 1;

Select *
from layoffs_staging2
where industry like 'Crypto%';

UPDATE layoffs_staging2
set industry = 'Crypto'
where industry like 'Crypto%';

Select distinct industry
from  layoffs_staging2;


Select distinct Location
from  layoffs_staging2;

Select distinct country
from  layoffs_staging2
order by 1;

UPDATE layoffs_staging2
set country = trim(Trailing '.' from country)
where country like 'United States%';

select `date`
from  layoffs_staging2;

select `date`,
str_to_Date( `date`, '%m/%d/%Y')
from  layoffs_staging2;

UPDATE layoffs_staging2
set `Date` = str_to_Date( `date`, '%m/%d/%Y');

Alter Table layoffs_staging2
modify column `Date` Date;

select *
from  layoffs_staging2;


--  3. Null Values or Blanks Values

select *
from  layoffs_staging2
where total_laid_off is null
and percentage_laid_off is null ;

select * 
from layoffs_staging2
where industry is null 
or industry = '';

select t1.industry, t2.industry
from layoffs_staging2 t1
join layoffs_staging2 t2
    On t1.company = t2.company
    and t1.location = t2.location
where (t1.industry is null or t1.industry = '')
and t2.industry is not null;


UPDATE layoffs_staging2 t1
join layoffs_staging2 t2
    On t1.company = t2.company
    set t1.industry = t2.industry
where t1.industry is null 
and t2.industry is not null;

UPDATE layoffs_staging2
set industry = null
where industry = '';

Select *
from layoffs_staging2;

select * 
from layoffs_staging2
where total_laid_off is null
and percentage_laid_off is null;

delete  
from layoffs_staging2
where total_laid_off is null
and percentage_laid_off is null;

Select *
from layoffs_staging2;

alter table layoffs_staging2
drop column row_num





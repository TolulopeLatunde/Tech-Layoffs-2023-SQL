CREATE OR REPLACE TABLE cleaned AS
WITH normalized AS (
 SELECT trim(company) company, nullif(trim("location"),'') AS "location",
 CASE WHEN trim(industry) LIKE 'Crypto%' THEN 'Crypto' ELSE nullif(trim(industry),'') END industry,
 try_cast(total_laid_off AS BIGINT) total_laid_off,
 try_cast(percentage_laid_off AS DOUBLE) percentage_laid_off,
 coalesce(try_cast("date" AS DATE), CAST(try_strptime("date",'%m/%d/%Y') AS DATE)) event_date,
 nullif(trim(stage),'') stage, rtrim(trim(country),'.') country,
 try_cast(funds_raised_millions AS DOUBLE) funds_raised_millions
 FROM raw
)
SELECT DISTINCT * FROM normalized
WHERE company IS NOT NULL AND company <> ''
AND (total_laid_off IS NOT NULL OR percentage_laid_off IS NOT NULL)
AND (total_laid_off IS NULL OR total_laid_off >= 0)
AND (percentage_laid_off IS NULL OR percentage_laid_off BETWEEN 0 AND 1);

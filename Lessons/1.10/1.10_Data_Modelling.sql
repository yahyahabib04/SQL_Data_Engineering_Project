SHOW DATABASES;



USE data_jobs;
SHOW TABLES;

DESCRIBE job_postings_fact;



-- find missing salary (year, hourly)
    -- how many per conutry

-- orders countries by missing salary by DESC count
SELECT 
    job_country,
    COUNT(*) AS missing_salary_count
FROM 
    job_postings_fact 
WHERE 
    salary_year_avg IS NULL
AND 
    salary_hour_avg IS NULL
GROUP BY 
    job_country
ORDER BY 
Q   missing_salary_count DESC;


-- order countries by missing salary by country name 
SELECT 
    job_country,
    COUNT(*) OVER (PARTITION BY job_country) 
    AS missing_salary_count
FROM 
    job_postings_fact 
WHERE 
    salary_year_avg IS NULL
AND 
    salary_hour_avg IS NULL
GROUP BY 
    job_country
ORDER BY 
    job_country;

SELECT DISTINCT
    job_country,
    COUNT(*) OVER (PARTITION BY job_country) AS total_postings,
    SUM(CASE WHEN salary_year_avg IS NULL AND salary_hour_avg IS NULL THEN 1 ELSE 0 END) 
        OVER (PARTITION BY job_country) AS missing_salary_count,
    ROUND(100.0 * SUM(CASE WHEN salary_year_avg IS NULL AND salary_hour_avg IS NULL THEN 1 ELSE 0 END) 
        OVER (PARTITION BY job_country) / COUNT(*) OVER (PARTITION BY job_country), 2) AS pct_missing
FROM job_postings_fact
ORDER BY missing_salary_count ASC
LIMIT 20;
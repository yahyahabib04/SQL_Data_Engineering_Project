
-- CASTING date column into differnt dtypes
SELECT 
    job_posted_date,
    job_posted_date::DATE AS Date,
    job_posted_date::TIME AS Time,
    job_posted_date::TIMESTAMP AS Timestamp,
    job_posted_date::TIMESTAMPTZ AS Timestampz



FROM job_postings_fact 
LIMIT 10;


-- casting sting into timestamp,
-- then applying differnet time zone to see the time ther
SELECT 
    '2026-01-01 00:00:00+00'::TIMESTAMPTZ AT TIME ZONE 'EST';


SELECT
    job_title_short,
    job_location,
    job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'EST'
FROM job_postings_fact
WHERE job_location = 'Lo';






SELECT
    COUNT(job_id),
    EXTRACT(HOUR FROM job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'Europe/London') AS job_hour_posted
FROM job_postings_fact
WHERE job_country = 'United Kingdom'
GROUP BY EXTRACT(HOUR FROM job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'Europe/London')
ORDER BY job_hour_posted ASC;



SELECT UNNEST([1,1,1,2])
EXCEPT ALL
SELECT UNNEST([1,1,3]);




CREATE TEMP TABLE job_2023 AS

SELECT * EXCLUDE (job_id, job_posted_date)
FROM job_postings_fact
WHERE EXTRACT(YEAR FROM job_posted_date) = 2023 ;

SELECT 
COUNT(*)
FROM jobs_2023;



CREATE TEMP TABLE job_2024 AS

SELECT * EXCLUDE (job_id, job_posted_date)
FROM job_postings_fact
WHERE EXTRACT(YEAR FROM job_posted_date) = 2024;

SELECT 
COUNT(*)
FROM job_2024;



SELECT
    '2023_jobs' AS table_name,
    COUNT(*) AS record_count
    
FROM job_2023

UNION  

SELECT 
    '2024_jobs' AS table_name,
    COUNT(*) AS record_count
FROM job_2024;

-- results
-- ┌────────────┬──────────────┐
-- │ table_name │ record_count │
-- │  varchar   │    int64     │
-- ├────────────┼──────────────┤
-- │ 2023_jobs  │       787356 │
-- │ 2024_jobs  │       483959 │
-- └────────────┴──────────────┘
-- 1,271,315

-- union (record from both years exolcuding duplicates)
-- 1081500
SELECT * FROM job_2023
UNION  
SELECT * FROM job_2024;



-- union all (all records from both years) 
-- 1271315
SELECT * FROM job_2023
UNION  ALL
SELECT * FROM job_2024;

-- interect (common rows from both tables) 
-- 18761
SELECT * FROM job_2023
INTERSECT 
SELECT * FROM job_2024;


-- intersect all
-- 21204
SELECT * FROM job_2023
INTERSECT ALL 
SELECT * FROM job_2024;

-- except 
-- 709716
SELECT * FROM job_2023
EXCEPT  
SELECT * FROM job_2024;

-- except all
-- 462755
SELECT * FROM job_2024
EXCEPT ALL 
SELECT * FROM job_2023;






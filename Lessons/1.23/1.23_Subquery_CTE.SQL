SELECT 
    *
FROM (
    SELECT * 
    FROM job_postings_fact
    WHERE salary_year_avg IS NOT NULL 
        OR salary_hour_avg IS NOT NULL
    ) AS valid_salaries
LIMIT 10;


WITH valid_salaries AS (
    SELECT * 
    FROM job_postings_fact 
    WHERE salary_year_avg IS NOT NULL   
    OR salary_hour_avg IS NOT NULL)

SELECT *
FROM valid_salaries
LIMIT 10;


-- MEDIAN Job salary compared individual job salary

SELECT 
    job_title_short,
    ROUND(salary_hour_avg,2),
    ROUND((
    SELECT 
        MEDIAN(salary_hour_avg)
    FROM job_postings_fact),2) AS market_median_salary
FROM job_postings_fact
WHERE salary_hour_avg IS NOT NULL

LIMIT 10;



-- Compare median hourly salary by remote job role
-- against the overall market median

SELECT
    job_title_short,
    MEDIAN(ROUND(salary_hour_avg, 2)) AS median_salary_by_role,
    ROUND(
        (
            SELECT MEDIAN(salary_hour_avg)
            FROM job_postings_fact
            WHERE job_work_from_home IS TRUE
        ),
        2
    ) AS market_remote_median_salary
FROM (
    -- Keep only remote jobs
    SELECT
        job_title_short,
        salary_hour_avg
    FROM job_postings_fact
    WHERE job_work_from_home IS TRUE
) AS remote_jobs
GROUP BY job_title_short
LIMIT 10;





-- # Scenario 3 - Subquery in'HAVING
-- Keep only job titles whose median salary is above the overall median:

SELECT
    job_title_short,
    MEDIAN(ROUND(salary_hour_avg, 2)) AS median_salary_by_role,
    ROUND(
        (
            SELECT MEDIAN(salary_hour_avg)
            FROM job_postings_fact
            WHERE job_work_from_home IS TRUE;
        )  ,2) AS market_remote_median_salary
FROM (
    -- Keep only remote jobs
    SELECT
        job_title_short,
        salary_hour_avg
    FROM job_postings_fact
    WHERE job_work_from_home IS TRUE
) AS remote_jobs
GROUP BY job_title_short
HAVING MEDIAN(salary_hour_avg) > 
    (SELECT 
        MEDIAN(salary_hour_avg) 
    FROM job_postings_fact) 
;


WITH 
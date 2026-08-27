-- Subquery


-- job postings where salaries are not missing, using CTE
-- CTE
WITH valid_salaries AS (
    SELECT 
        * 
    FROM job_postings_fact 
    WHERE 
    salary_year_avg IS NOT NULL
    OR salary_hour_avg IS NOT NULL
)
SELECT 
    *
FROM valid_salaries 
LIMIT 10;

-- job postings where salaries are not missing, using subquery
-- Subquery
SELECT  
    *
FROM 
    (SELECT * 
    FROM job_postings_fact 
    WHERE salary_year_avg IS NOT NULL
        OR salary_hour_avg IS NOT NULL
) AS valid_salaries
LIMIT 10;




-- show each job's salary next to overall market average
-- subquery

-- remote job postings, show job title, its salary_year_avg, 
-- overall average across all jobs, differnece between the 2 

SELECT
    job_title_short,
    -- AVG salary by role
    ROUND(salary_year_avg,2) AS average_salary_by_role,
    --AVG salary from all jobs
    ROUND((SELECT AVG(salary_year_avg) AS avg_all_jobs
        FROM job_postings_fact
    ),2) AS all_jobs_average_salary,
    avg_all_jobs - average_salary_by_role AS salary_diff 
    


FROM job_postings_fact
WHERE job_work_from_home IS TRUE
LIMIT 10;



-- Business Context:
-- Identify the top 10 remote job postings that pay the most above the overall
-- market average salary. This helps highlight highly competitive remote offers,
-- useful for benchmarking pay or spotting standout roles in the job market.

SELECT
    job_title_short,
    ROUND(salary_year_avg, 2)                                  AS salary_year_avg,

    -- Overall average salary across all job postings (market benchmark)
    ROUND(
        (SELECT AVG(salary_year_avg) FROM job_postings_fact),
        2
    )                                                           AS market_avg_salary,

    -- How far this posting's salary is above/below the market average
    ROUND(
        salary_year_avg - (SELECT AVG(salary_year_avg) FROM job_postings_fact),
        2
    )                                                           AS salary_diff_from_avg

FROM job_postings_fact
WHERE job_work_from_home IS TRUE
  AND salary_year_avg IS NOT NULL      -- exclude postings with no salary data
ORDER BY salary_diff_from_avg DESC     -- highest-paying outliers first
LIMIT 10;


-- Business Context:
-- Identify which job titles have been reliably well-paying over the last
-- 6 months, filtering out titles with too few postings to trust the average.

SELECT
    job_title_short,
    ROUND(AVG(salary_year_avg), 2) AS avg_salary_last_6mo

FROM (
    SELECT * FROM job_postings_fact
    WHERE job_posted_date >= (SELECT MAX(job_posted_date) FROM job_postings_fact) - INTERVAL '6 months'
      AND salary_year_avg IS NOT NULL
) AS recent_salaried_postings

GROUP BY job_title_short
HAVING COUNT(job_title_short) > 200
ORDER BY avg_salary_last_6mo DESC;


-- Goal to evaluate whether to expand hiring outside of the US. 
-- Compare average salaries by country against UK baseline
-- inclide only countries where average pay is higher in UK
-- only include countries with at leaset 50 postings or more

 -- calaculate average pay per country, group by, 
 -- filter if above uk (group by having)



SELECT 
    job_country,
    AVG(salary_year_avg) AS average_salary_by_country

FROM job_postings_fact
GROUP BY job_country

HAVING COUNT(salary_year_avg) > 50 AND 
    AVG(salary_year_avg) > (
        SELECT AVG(salary_year_avg) 
        FROM job_postings_fact 
        WHERE job_country = 'United Kingdom');
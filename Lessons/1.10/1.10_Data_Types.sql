SELECT 
    CAST(job_id AS VARCHAR) ||'-'||CAST(company_id AS VARCHAR), 
    CAST(job_work_from_home AS INT),
    CAST(job_posted_date AS DATE),
    CAST(salary_year_avg AS DECIMAL(10,0))
FROM job_postings_fact;


SELECT  job_id::VARCHAR AS job_id
FROM job_postings_fact;

SELECT (4+32) :: FLOAT;
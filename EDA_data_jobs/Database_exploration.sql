

-- Show all tables across all schemas and catalogs

SELECT 
    *
FROM information_schema.tables;


-- showing tables from data_jobs database

SELECT  
    table_name
FROM information_schema.tables
WHERE table_catalog = 'data_jobs';



-- Quick exploration of job_postings_fact table
DESCRIBE job_postings_fact;


-- show all columns within the 4 tables in the data_jobs database
SELECT 
    table_name,
    column_name
FROM 
    information_schema.columns
WHERE table_name IN (
    'job_postings_fact',
    'skills_dim', 
    'skills_job_dim',
    'company_dim'
);

/*
┌───────────────────┬───────────────────────┐
│    table_name     │      column_name      │
│      varchar      │        varchar        │
├───────────────────┼───────────────────────┤
│ skills_dim        │ skill_id              │
│ skills_dim        │ skills                │
│ skills_dim        │ type                  │
│ job_postings_fact │ job_id                │
│ job_postings_fact │ company_id            │
│ job_postings_fact │ job_title_short       │
│ job_postings_fact │ job_title             │
│ job_postings_fact │ job_location          │
│ job_postings_fact │ job_via               │
│ job_postings_fact │ job_schedule_type     │
│ job_postings_fact │ job_work_from_home    │
│ job_postings_fact │ search_location       │
│ job_postings_fact │ job_posted_date       │
│ job_postings_fact │ job_no_degree_mention │
│ job_postings_fact │ job_health_insurance  │
│ job_postings_fact │ job_country           │
│ job_postings_fact │ salary_rate           │
│ job_postings_fact │ salary_year_avg       │
│ job_postings_fact │ salary_hour_avg       │
│ skills_job_dim    │ skill_id              │
│ skills_job_dim    │ job_id                │
│ company_dim       │ company_id            │
│ company_dim       │ name                  │
│ company_dim       │ link                  │
│ company_dim       │ link_google           │
│ company_dim       │ thumbnail             │
└───────────────────┴───────────────────────┘
*/

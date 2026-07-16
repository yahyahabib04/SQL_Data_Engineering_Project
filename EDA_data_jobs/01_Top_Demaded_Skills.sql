-- goal is to see the skill most in demand
-- finding the skills the top 10 most in demand skills for Data Engineer job postiings in United Kigdom
-- to help job searches identify what skills are most important to develop
SELECT 
    sd.skills,
    COUNT(*) AS skills_demand   
FROM   
    job_postings_fact AS jpf
INNER JOIN
    skills_job_dim AS sjd 
ON 
    jpf.job_id = sjd.job_id
INNER JOIN 
    skills_dim AS sd
ON 
    sd.skill_id = sjd.skill_id

WHERE 
    job_title_short = 'Data Engineer'
AND
job_country = 'United Kingdom'
    
GROUP BY sd.skills

ORDER BY skills_demand DESC
LIMIT 20;


-- Results show python, SQL most in demand programming skills,
-- with regards to cloud platfoms azure leads, with AWS and GCP following
-- Dataplatform leaders as Databrciks and snowflake
-- orchestration tools air flow is leading
-- version control leader is git
/*
┌────────────┬───────────────┐
│   skills   │ skills_demand │
│  varchar   │     int64     │
├────────────┼───────────────┤
│ sql        │         16658 │
│ python     │         15576 │
│ azure      │         11879 │
│ aws        │          9202 │
│ databricks │          5155 │
│ spark      │          5074 │
│ gcp        │          3807 │
│ power bi   │          3710 │
│ snowflake  │          3595 │
│ java       │          3301 │
│ airflow    │          2799 │
│ sql server │          2594 │
│ scala      │          2567 │
│ kafka      │          2548 │
│ redshift   │          2329 │
│ pyspark    │          2036 │
│ hadoop     │          1877 │
│ git        │          1833 │
│ terraform  │          1800 │
│ tableau    │          1799 │
└────────────┴───────────────┘

*/





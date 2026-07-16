-- finding highest paying skills,
-- So job searches can choose what to prioities



SELECT

    sd.skills, 
    ROUND(MEDIAN(jpf.salary_year_avg),0) AS median_salary, 
    COUNT(sjd.skill_id) AS skill_count
    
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
    job_work_from_home = TRUE
AND job_country = 'United Kingdom'
AND job_title_short = 'Data Engineer'


GROUP BY skills
HAVING COUNT(sd.skill_id) >= 100


ORDER BY median_salary DESC
LIMIT 25
;


/*
┌────────────┬───────────────┬─────────────┐
│   skills   │ median_salary │ skill_count │
│  varchar   │    double     │    int64    │
├────────────┼───────────────┼─────────────┤
│ bigquery   │      135000.0 │         149 │
│ terraform  │      135000.0 │         187 │
│ go         │      135000.0 │         144 │
│ sql server │      135000.0 │         179 │
│ snowflake  │      134825.0 │         301 │
│ scala      │      131575.0 │         195 │
│ gcp        │      131575.0 │         317 │
│ azure      │      131575.0 │         921 │
│ kubernetes │      131575.0 │         151 │
│ java       │      128150.0 │         235 │
│ docker     │      128150.0 │         157 │
│ redshift   │      128150.0 │         249 │
│ hadoop     │      120718.0 │         194 │
│ airflow    │      120718.0 │         298 │
│ mongodb    │      113286.0 │         118 │
│ kafka      │      113286.0 │         206 │
│ spark      │      113286.0 │         409 │
│ sql        │      113286.0 │        1394 │
│ aws        │      110000.0 │         807 │
│ databricks │      106270.0 │         370 │
│ nosql      │      101250.0 │         166 │
│ python     │      100000.0 │        1281 │
│ flow       │       67500.0 │         149 │
│ pyspark    │       60000.0 │         174 │
│ power bi   │       50000.0 │         280 │
└────────────┴───────────────┴─────────────┘
*/
-- Highest paying skills lean cloud/infra & niche warehouse tools
-- Top payers: bigquery, terraform, gcp, azure, snowflake, kubernetes
-- Core skills (sql, python, aws) pay less despite high demand
-- power bi and pyspark stand out as low pay despite decent demand
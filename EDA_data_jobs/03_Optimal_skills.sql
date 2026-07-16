

-- finding highest paying skills 
-- group by skill and demand

SELECT
    sd.skills,
    ROUND(MEDIAN(jpf.salary_year_avg), 0) AS median_salary,
    COUNT(*) AS demand_count,
    ROUND(LN(COUNT(sjd.skill_id)), 2) AS ln_demand_count,
    ROUND(MEDIAN(jpf.salary_year_avg) * LN(COUNT(sjd.skill_id)) / 1_000_000, 2)  AS optimal_score

FROM 
    job_postings_fact AS jpf
INNER JOIN 
    skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
INNER JOIN 
    skills_dim AS sd
    ON sd.skill_id = sjd.skill_id

WHERE 
    jpf.job_work_from_home = TRUE
    AND jpf.job_country = 'United Kingdom'
    AND jpf.job_title_short = 'Data Engineer'

GROUP BY sd.skills
HAVING COUNT(sd.skill_id) >= 100

ORDER BY optimal_score DESC
LIMIT 25;




/*
┌────────────┬───────────────┬──────────────┬─────────────────┬───────────────┐
│   skills   │ median_salary │ demand_count │ ln_demand_count │ optimal_score │
│  varchar   │    double     │    int64     │     double      │    double     │
├────────────┼───────────────┼──────────────┼─────────────────┼───────────────┤
│ azure      │      131575.0 │          921 │            6.83 │           0.9 │
│ sql        │      113286.0 │         1394 │            7.24 │          0.82 │
│ snowflake  │      134825.0 │          301 │            5.71 │          0.77 │
│ gcp        │      131575.0 │          317 │            5.76 │          0.76 │
│ aws        │      110000.0 │          807 │            6.69 │          0.74 │
│ python     │      100000.0 │         1281 │            7.16 │          0.72 │
│ terraform  │      135000.0 │          187 │            5.23 │          0.71 │
│ redshift   │      128150.0 │          249 │            5.52 │          0.71 │
│ java       │      128150.0 │          235 │            5.46 │           0.7 │
│ sql server │      135000.0 │          179 │            5.19 │           0.7 │
│ airflow    │      120718.0 │          298 │             5.7 │          0.69 │
│ scala      │      131575.0 │          195 │            5.27 │          0.69 │
│ bigquery   │      135000.0 │          149 │             5.0 │          0.68 │
│ spark      │      113286.0 │          409 │            6.01 │          0.68 │
│ go         │      135000.0 │          144 │            4.97 │          0.67 │
│ kubernetes │      131575.0 │          151 │            5.02 │          0.66 │
│ docker     │      128150.0 │          157 │            5.06 │          0.65 │
│ hadoop     │      120718.0 │          194 │            5.27 │          0.64 │
│ databricks │      106270.0 │          370 │            5.91 │          0.63 │
│ kafka      │      113286.0 │          206 │            5.33 │           0.6 │
│ mongodb    │      113286.0 │          118 │            4.77 │          0.54 │
│ nosql      │      101250.0 │          166 │            5.11 │          0.52 │
│ flow       │       67500.0 │          149 │             5.0 │          0.34 │
│ pyspark    │       60000.0 │          174 │            5.16 │          0.31 │
│ power bi   │       50000.0 │          280 │            5.63 │          0.28 │
└────────────┴───────────────┴──────────────┴─────────────────┴───────────────┘
*/



-- Optimal score (median salary x ln(demand)) balances pay with market demand
-- Azure comes out top overall - strong pay AND high demand, not just niche
-- sql, snowflake, gcp, aws round out the top tier - broad demand + solid pay
-- Niche/high-pay skills (bigquery, terraform, go) rank lower here since demand is smaller
-- power bi, pyspark, flow remain worst combo - low pay AND low demand
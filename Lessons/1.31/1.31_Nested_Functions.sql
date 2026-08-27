
-- Array INTRO 

SELECT ['SQL','Python', 'R'] AS skills_array;


WITH skills AS (
    SELECT 'Python' AS skill
    UNION ALL 
    SELECT 'SQL'
    UNION ALL
    SELECT 'R'
), skills_array AS (
    SELECT ARRAY_AGG(skill ORDER BY skill) AS skills
    FROM skills
)
SELECT 
    skills[1] AS first_skill,
    skills[2] AS second_skill,
    skills[3] AS third_skill
FROM skills_array;



-- STRUCT 
SELECT {skills: 'python', type:'programming'} AS skill_struct;


WITH skill_struct AS (
    SELECT  
        struct_pack (
            skill  := 'python'

            type   := 'programming' 
        ) AS s
)

SELECT 
    s.skill,
    s.type    
FROM skill_struct;



WITH skill_table AS(
    SELECT 'Python' AS skill, 'programming' AS types
    UNION ALL 
    SELECT 'SQL', 'Query_language'
    UNION ALL
    SELECT 'R', 'programming'
    
)
SELECT 
    struct_pack(
        skills := skill,
        type := types
    )
FROM skill_table; 
USE data_jobs;

DROP DATABASE IF EXISTS jobs_mart;
CREATE DATABASE jobs_mart;

SHOW DATABASES;

SELECT *
FROM information_schema.schemata
WHERE catalog_name = 'jobs_mart';

USE jobs_mart;

CREATE SCHEMA staging;

CREATE TABLE staging.preferred_roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR
);

SELECT *
FROM information_schema.tables
WHERE table_catalog = 'jobs_mart';

INSERT INTO staging.preferred_roles (role_id, role_name)
VALUES
    (1, 'Data Engineer'),
    (2, 'Data Analyst'),
    (3, 'Machine Learning Engineer'),
    (4, 'Data Scientist'),
    (5, 'Senior Data Engineer');

ALTER TABLE staging.preferred_roles
ADD COLUMN preferred_role BOOLEAN;

UPDATE staging.preferred_roles
SET preferred_role = TRUE
WHERE role_id IN (1, 5);

UPDATE staging.preferred_roles
SET preferred_role = FALSE
WHERE role_id IN (2, 3, 4);

ALTER TABLE staging.preferred_roles
RENAME TO priority_roles;

ALTER TABLE staging.priority_roles
RENAME COLUMN preferred_role TO priority_lvl;

ALTER TABLE staging.priority_roles
ALTER COLUMN priority_lvl
SET DATA TYPE INTEGER;

UPDATE staging.priority_roles
SET priority_lvl = 3
WHERE role_id IN (3, 4, 2);

SELECT *
FROM staging.priority_roles;



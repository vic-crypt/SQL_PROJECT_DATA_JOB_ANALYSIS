CREATE TABLE job_january AS
SELECT *
FROM (SELECT *
 FROM job_postings_fact
WHERE EXTRACT (MONTH FROM job_posted_date) = 1) 
AS january_jobs;

CREATE TABLE job_february AS
SELECT *
FROM job_postings_fact
WHERE EXTRACT(MONTH FROM job_posted_date) = 2;

CREATE TABLE job_march AS
SELECT *
FROM job_postings_fact
WHERE EXTRACT(MONTH FROM job_posted_date) = 3;


SELECT 
    job_title,
    salary_year_avg,
CASE
    WHEN salary_year_avg >= 100000 THEN 'High Salary'
    WHEN salary_year_avg >= 50000 THEN 'Medium Salary'
    ELSE 'Low Salary'
END AS salary_bucket
FROM job_postings_fact
WHERE 
    job_title_short = 'Data Scientist'



SELECT
    skills_dim.skills,
    top_skills.skill_count
FROM (
    SELECT
       skill_id,
       COUNT(*) AS skill_count
    FROM skills_job_dim
    GROUP BY skill_id
    ORDER BY skill_count DESC
    LIMIT 5
) AS top_skills
INNER JOIN skills_dim ON top_skills.skill_id = skills_dim.skill_id;


SELECT 
    company_id,
    job_count,
    CASE
       WHEN job_count < 10 THEN 'Low'
       WHEN job_count BETWEEN 10 AND 50 THEN 'Medium'
       WHEN job_count > 50 THEN 'High'
    END AS size_category
FROM (
    SELECT
        company_id,
        COUNT(*) AS job_count
    FROM job_postings_fact
    GROUP BY company_id
) AS company_counts;
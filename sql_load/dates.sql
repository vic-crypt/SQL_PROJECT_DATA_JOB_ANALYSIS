SELECT 
    job_schedule_type,
    AVG(salary_year_avg) AS avg_salary_year,
    AVG(salary_hour_avg) AS avg_salary_hour   -- <-- Comma removed
FROM job_postings_fact
WHERE job_posted_date >= '2023-06-01'
GROUP BY job_schedule_type;

SELECT
    EXTRACT(MONTH FROM job_posted_date AT TIME ZONE 'UTC') AS month,
    COUNT(job_id) AS job_count
FROM job_postings_fact
WHERE 
    EXTRACT(YEAR FROM job_posted_date) = 2023
GROUP BY month
ORDER BY month;

SELECT
    company_dim.name AS company_name,
    COUNT(job_postings_fact.job_id) AS job_count
FROM job_postings_fact
INNER JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
WHERE job_health_insurance = TRUE AND EXTRACT(QUARTER FROM job_posted_date) = 2 AND EXTRACT(YEAR FROM job_posted_date) = 2023
GROUP BY
   company_name;
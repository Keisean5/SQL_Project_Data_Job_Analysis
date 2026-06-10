/*
Question: What are the top-paying data analyst jobs?
- Identify the top 10 highest-paying Data Analyst roles that are available remotely.
- Focuses on job postings with specified salaries.
- Why? Aims to highlight the top-paying opportunities for Data Analysts, offering insights into employment options and location flexibility.
*/


SELECT
    job_id,
    job_title,
    company_dim.name AS company_name,
    job_location,
    job_schedule_type,
    salary_year_avg
    --EXTRACT(MONTH FROM job_posted_date) AS month,
	--EXTRACT(YEAR FROM job_posted_date) AS year
FROM
    job_postings_fact
LEFT JOIN
    company_dim ON company_dim.company_id = job_postings_fact.company_id
WHERE
    job_title_short = 'Data Analyst' AND
    job_location = 'Anywhere' AND
    --company_dim.name != 'Akraya Inc' AND
    salary_year_avg IS NOT NULL AND 
    EXTRACT(YEAR FROM job_posted_date) = 2025
ORDER BY
    salary_year_avg DESC
LIMIT 10;
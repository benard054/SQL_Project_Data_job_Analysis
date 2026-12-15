SELECT 
    job_title_short AS job_title,
    COUNT(*) AS total_jobs,
    AVG(salary_year_avg) AS annual_salary_avg,
    MAX (salary_hour_avg) hourly_max_slary
FROM job_postings_fact
GROUP BY job_title_short
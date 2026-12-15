/*
Find job postings from the first quarter that have a salary greater than $70k
 -combine job postings tables from the first quarter of 2023 (jan-mar)
 -Get job postings with an average yearly salary > $70,000
 */ 

-- you can iclude the table name or not
SELECT
      job_title_short,
      job_location,
      job_via,
      job_posted_date::date,
      salary_year_avg
FROM (
    SELECT *
    from january_jobs
    UNION ALL
    SELECT *
    from february_jobs
    UNION ALL
    SELECT *
    from march_jobs) As quarter1_job_postings
WHERE 
     salary_year_avg > 70000 AND
      job_title_short = 'Data Analyst'
ORDER BY
        salary_year_avg DESC;

-- Query runs fine also in here
SELECT
      job_title_short,
      job_location,
      job_via,
      job_posted_date::date,
      salary_year_avg
FROM (
    SELECT *
    from january_jobs
    UNION ALL
    SELECT *
    from february_jobs
    UNION ALL
    SELECT *
    from march_jobs) As quarter1_job_postings
WHERE 
     salary_year_avg > 70000 AND
      job_title_short = 'Data Analyst'
ORDER BY
        salary_year_avg DESC;
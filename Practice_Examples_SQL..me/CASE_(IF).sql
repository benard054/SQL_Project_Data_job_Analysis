-- USING SELECT
SELECT
    job_title_short,
    job_location,
    CASE
        WHEN job_location = 'Anywhere' THEN 'Remote'
        WHEN job_location = 'New York' THEN 'Local'
        ELSE 'onsite'
     END AS location_category
FROM job_postings_fact;

-- in GROUP BY
SELECT
    COUNT(job_id) AS number_of_jobs,
    CASE
        WHEN job_location = 'Anywhere' THEN 'Remote'
        WHEN job_location = 'New York' THEN 'Local'
        ELSE 'onsite'
     END AS location_category
FROM 
    job_postings_fact
WHERE
    job_title_short = 'Data Analyst'
 GROUP BY
     location_category;

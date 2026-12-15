SELECT 
   job_title_short AS title,
   job_location AS location,
   job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'EAT'AS date,
EXTRACT( MONTH FROM job_posted_date) As date_month,
EXTRACT( YEAR FROM job_posted_date) As date_year
FROM job_postings_fact
LIMIT 5;

/*SELECT DISTINCT 
              job_title_short AS job_title,
              salary_year_avg AS salary_paid
FROM job_postings_fact
WHERE salary_year_avg  < 5000000
ORDER BY salary_paid DESC 

-- I have runned my first personal Query to get salary avg(single line comment) --
I can also write mutiple line comment to specify my query, and avoid confusion using */


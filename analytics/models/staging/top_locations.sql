SELECT 
        job_location,
        COUNT(*) AS Postings

FROM {{ ref('job_postings') }}

GROUP BY job_location
ORDER BY Postings DESC
LIMIT 10

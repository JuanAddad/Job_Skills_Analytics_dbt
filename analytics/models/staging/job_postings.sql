{{ config(materialized= 'view') }}


SELECT * 
EXCLUDE (
    search_location, 
    error, 
    error_message, 
    job_detected_extensions_raw, 
    job_extensions_raw, 
    job_posted_at, 
    job_salary)
FROM {{ source ('raw', 'job_postings') }}
WHERE error IS NULL
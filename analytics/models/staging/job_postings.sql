SELECT * 
EXCLUDE (
    search_location, 
    error, 
    error_message, 
    job_detected_extensions_raw, 
    job_extensions_raw, 
    job_posted_at, 
    job_salary)
FROM '../data/raw/raw_job_postings_*.parquet'
WHERE error IS NULL
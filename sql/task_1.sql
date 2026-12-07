-- Task 1a
-- Number of applications per education area

SELECT
    "Utbildningsområde",
     COUNT(*) AS total_applications
FROM staging.applications
GROUP BY "Utbildningsområde"
ORDER BY total_applications DESC;
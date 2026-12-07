-- Task 1a
-- Number of applications per education area

SELECT
    "Utbildningsområde",
     COUNT(*) AS total_applications
FROM staging.applications
GROUP BY "Utbildningsområde"
ORDER BY total_applications DESC;

-- Task 1b
-- Number of granted applications per education area

SELECT
    "Utbildningsområde",
     COUNT(*) AS granted_applications
FROM staging.applications
WHERE "Beslut" = 'Beviljad'
GROUP BY "Utbildningsområde"
ORDER BY  granted_applications DESC;


-- Calculate the worldwide total number of cases and deaths
SELECT 
    SUM(cases) AS total_cases,
    SUM(deaths) AS total_deaths
FROM dataset;


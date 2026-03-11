-- Calculate the cumulative running total of deaths and cases by day for the United Kingdom
SELECT 
    dateRep AS date,
    SUM(deaths) OVER (ORDER BY dateRep) AS cumulative_UK_deaths,
    SUM(cases) OVER (ORDER BY dateRep) AS cumulative_UK_cases
FROM dataset
WHERE countriesAndTerritories = 'United_Kingdom'
ORDER BY dateRep;


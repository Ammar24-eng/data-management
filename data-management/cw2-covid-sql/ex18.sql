-- Calculate the percentage of total deaths out of total cases for each country and select the top 10 countries
SELECT 
    countriesAndTerritories,
    ROUND((SUM(deaths) * 100.0) / SUM(cases), 2) AS percentage_deaths_of_cases
FROM dataset
GROUP BY countriesAndTerritories
HAVING SUM(cases) > 0  -- Ensure that we don't divide by zero
ORDER BY percentage_deaths_of_cases DESC
LIMIT 10;


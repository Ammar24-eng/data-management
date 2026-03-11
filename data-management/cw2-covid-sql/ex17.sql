-- Calculate the total number of cases and deaths as a percentage of the population for each country
SELECT 
    countriesAndTerritories,
    ROUND((SUM(cases) * 100.0) / popData2020, 2) AS percentage_cases_of_population,
    ROUND((SUM(deaths) * 100.0) / popData2020, 2) AS percentage_deaths_of_population
FROM dataset
GROUP BY countriesAndTerritories, popData2020
ORDER BY countriesAndTerritories ASC;


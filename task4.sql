USE world;

-- SELECT
SELECT * FROM country;

-- WHERE
SELECT Name, Continent, Population
FROM country
WHERE Continent='Asia';

-- ORDER BY
SELECT Name, Population
FROM country
ORDER BY Population DESC;

-- GROUP BY
SELECT Continent, COUNT(*) AS Total_Countries
FROM country
GROUP BY Continent;

-- INNER JOIN
SELECT c.Name AS Country, ci.Name AS City
FROM country c
INNER JOIN city ci
ON c.Code=ci.CountryCode
LIMIT 20;

-- LEFT JOIN
SELECT c.Name AS Country, ci.Name AS City
FROM country c
LEFT JOIN city ci
ON c.Code=ci.CountryCode
LIMIT 20;

-- RIGHT JOIN
SELECT c.Name AS Country, ci.Name AS City
FROM country c
RIGHT JOIN city ci
ON c.Code=ci.CountryCode
LIMIT 20;

-- SUM
SELECT Continent, SUM(Population) AS Total_Population
FROM country
GROUP BY Continent;

-- AVG
SELECT Continent, AVG(Population) AS Average_Population
FROM country
GROUP BY Continent;

-- SUBQUERY
SELECT Name, Population
FROM country
WHERE Population >
(
SELECT AVG(Population)
FROM country
);

-- VIEW
CREATE VIEW Asian_Countries AS
SELECT Name, Population
FROM country
WHERE Continent='Asia';

SELECT * FROM Asian_Countries;

-- INDEX
CREATE INDEX idx_country_name
ON country(Name);

SHOW INDEX FROM country;
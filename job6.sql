-- Afficher la population totale du monde :
SELECT SUM(Population) AS population_totale
FROM world;

-- Afficher la population totale de chaque continent :
SELECT region, SUM(Population) AS population_totale
FROM world
GROUP BY region;

-- FROM → WHERE → GROUP BY → HAVING → SELECT → ORDER

-- Afficher le PIB total de chacun des continents :
SELECT
    CASE
        WHEN region IN ('NORTHERN AFRICA', 'SUB-SAHARAN AFRICA') THEN 'Afrique'
        WHEN region IN ('WESTERN EUROPE', 'EASTERN EUROPE', 'BALTICS') THEN 'Europe'
        WHEN region IN ('NORTHERN AMERICA', 'LATIN AMER. & CARIB') THEN 'Amérique'
        WHEN region IN ('ASIA (EX. NEAR EAST)', 'NEAR EAST') THEN 'Asie'
        WHEN region = 'OCEANIA' THEN 'Océanie'
        ELSE 'Autre'                                  -- tout ce qui n'a pas été prévu
    END AS continent,
    SUM(`GDP ($ per capita)` * population) AS `PIB par continent`
FROM world
GROUP BY continent;

-- Afficher le PIB total du continent africain : 
SELECT SUM(`GDP ($ per capita)`*population) AS `PIB continent africain`
FROM world
WHERE region IN ('SUB-SAHARAN AFRICA', 'NORTHERN AFRICA')

-- Compter les pays ayant une superficie supérieur ou égale à 1000000 SQR MILES² :
SELECT COUNT(*) AS nb_pays 
FROM world
WHERE `Area (sq. mi.)`>=1000000;

-- Afficher la population des pays suivants : Estonia, Latvia, Lithuania :
SELECT SUM(population) AS `Totall_pop`
FROM world
WHERE country IN ('Estonia', 'Latvia', 'Lithuania');

-- Affichage du nombre de pays de chaque continent :
SELECT region, COUNT(population) AS `NB_pays`
FROM world 
GROUP BY region;

-- Afficher les continents ayant une populatiion totale d'au moiins 100000000 d'individus ;
SELECT region, SUM(population) as `Total_pop`
FROM world
GROUP BY region
HAVING `Total_pop`>=100000000;
-- Revenons sur la base de donnée contenant la table World :
USE hello_dbms;

-- Afficher tous les pays dont la population est supérierue à celle de la Russie :
SELECT * FROM world WHERE Population > (SELECT Population FROM world WHERE Country = 'Russia');

-- Afficher tous les pays d'Europe dont le PIB est supérieur à celui de l'Italie :
SELECT * FROM world WHERE Region= 'WESTERN EUROPE' AND `GDP ($ per capita)` >(SELECT `GDP ($ per capita)` FROM world WHERE country='Italy');
-- Si on veut une affichage plus fin :
SELECT Country, `GDP ($ per capita)` FROM world WHERE Region= 'WESTERN EUROPE' AND `GDP ($ per capita)` >(SELECT `GDP ($ per capita)` FROM world WHERE country='Italy');  

-- Afficher tous les pyas dont la pipulation est supérieure à celle du Royaume Uni mais inférieure à celle de l'Allemagne : 
SELECT * FROM world WHERE Population > (SELECT Population FROM world WHERE Country = 'United Kingdom') AND Population < (SELECT Population FROM world WHERE Country = 'Germany');
-- En incluant l'ALlemagne et le Royaume Unis : 
SELECT * FROM world 
WHERE Population >= (SELECT Population FROM world WHERE Country = 'United Kingdom') 
AND Population <= (SELECT Population FROM world WHERE Country = 'Germany')
ORDER BY Population DESC;


-- Afficher les pays d'Europe avec leur population en pourcentage de celle de l'Allemagne
SELECT 
Country, population, 
ROUND(population*100/(SELECT population FROM world WHERE country="Germany"))
AS Pourcentage_Germany
FROM world WHERE region='WESTERN EUROPE';

-- Ajouter une VIEW, c'est à dire une requête enregistrée (et non les données) : 
CREATE VIEW world_pct_germany AS
SELECT country, population,
       ROUND(population*100/(SELECT population FROM world WHERE country='Germany')) AS Pourcentage_Germany
FROM world WHERE region = 'WESTERN EUROPE';

-- Afficher le plus grand pays de chaque continent en affichant son continent, son nom, sa superficie. Il faut faire une sous-requête: 
SELECT region, country, `Area (sq. mi.)`
FROM world w
WHERE `Area (sq. mi.)` = (
	SELECT MAX(`Area (sq. mi.)`)
	FROM world
	WHERE region = w.region)
ORDER BY `Area (sq. mi.)` DESC;


-- Trouver les continents où tous les pays ont une population inférieure ou égale à 25000000. On utilise HAVING pour filtrer : 
SELECT region
FROM world
GROUP BY region
HAVING MAX(population) <= 25000000;
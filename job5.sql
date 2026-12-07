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
-- 1)
SELECT population FROM world WHERE name='Germany'

--Nettoyage des noms de colonne :
UPDATE world SET country = TRIM(country), region = TRIM(region);

--2)
SELECT population FROM world WHERE name='Sweden'
SELECT population FROM world WHERE name='Norway'
SELECT population FROM world WHERE name='Denmark'

-- Affiche le nom du pays et sa population
SELECT country, population FROM world WHERE country = 'Germany';

-- Affiche plusieurs pays et leur population
SELECT country, population FROM world WHERE country IN ('Germany', 'Sweden', 'Denmark');

-- Affiche plusieurs pays avec un intervale choisis d'une valeur d'une colonne
SELECT country, `Area (sq. mi.)` FROM world WHERE `Area (sq. mi.)` BETWEEN 200000 AND 300000 


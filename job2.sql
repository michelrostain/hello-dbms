-- Afficher les nom de pays ayant "ai" dans le nom :
SELECT country FROM world WHERE LOCATE('ai', Country)

-- Afficher les noms de pays commençant par "al" :
SELECT country FROM world WHERE country LIKE 'al%';

-- Afficher les noms de pays finissant par "y" :
SELECT country FROM world WHERE country LIKE '%y';

-- Afficher les pays contenant "oo" ou "oe" :
SELECT country FROM world WHERE country LIKE '%oo%' OR country LIKE '%oe%';

-- Afficher les pays contenant 3 fois la lettre "a":
SELECT country FROM world WHERE country LIKE '%a%a%a%';
SELECT country FROM world WHERE CHAR_LENGTH(LOWER(country)) - CHAR_LENGTH(REPLACE(LOWER(country), 'a', ''))>=3;

-- Afficher les pays ayant "r" comme seconde lettre :
SELECT country FROM world WHERE country LIKE '_r%';

-- Afficher les pays finissant par "LAND" : 
SELECT country FROM world WHERE country LIKE '%land' ;

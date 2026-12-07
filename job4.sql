-- Création d'une base de donnée pour les prix Nobels
CREATE DATABASE IF NOT EXISTS nobel_prize;
CREATE TABLE nobel_prize.nobels (    -- nom complet base.table : pas besoin de USE
    year INT,
    subject VARCHAR(50),
    winner VARCHAR(50)
); 

-- Affiche les prix nobels de 1986 : 
SELECT * FROM nobels WHERE year=1986;

-- Affiche les prix Nobels de littérature :
SELECT * FROM nobels WHERE subject='Literature';

-- Affiche l'année et le sujet du prix Nobel d'Albert Einstein :
SELECT year, subject FROM nobels WHERE winner='Albert Einstein';

-- Afficher les détails (année, sujet, lauréat) du prix de littérature de 1980 à 1989 inclus : 
SELECT * FROM nobels WHERE subject='Literature' AND (year BETWEEN 1980 AND 1989);

-- Afficher les détails des Lauréats du prix de mathématiques. Dansun premier temps, nous cherchons à regarder quelles sont les différentes valeurs dans la colonne "Subject" :
SELECT DISTINCT subject FROM nobels;
-- Nous constatons qu'il n'y a pas de prix nobel de mathématique.

-- Ici "différent de" se note <>, et pourrait se noter != :
SELECT year, subject
FROM nobels
WHERE subject <> 'Literature'
  AND subject <> 'Chemistry'
  AND subject <> 'Physiology or Medicine'
  AND subject <> 'Physics';

SELECT year, subject
FROM nobels
WHERE subject NOT IN ('Literature', 'Chemistry', 'Physiology or Medicine', 'Physics', 'Peace', 'Economic Science');

-- 

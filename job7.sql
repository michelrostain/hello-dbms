-- Créer trois tables pour la base de données UEFA :
CREATE DATABASE IF NOT EXISTS UEFA_EURO_2012;
USE UEFA_EURO_2012;

CREATE TABLE IF NOT EXISTS eteam(
    id VARCHAR(3) PRIMARY KEY,
    teamname VARCHAR (255),
    coach VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS game (
    id INT PRIMARY KEY,
    mdate DATE,
    stadium VARCHAR(100),
    team1 VARCHAR(3),
    team2 VARCHAR(3),
    FOREIGN KEY (team1) REFERENCES eteam(id),
    FOREIGN KEY (team2) REFERENCES eteam(id)
);

CREATE TABLE IF NOT EXISTS goal(
    matchid INT,
    teamid VARCHAR(3),
    player VARCHAR (255),
    gtime INT,
    PRIMARY KEY (matchid, gtime),
    FOREIGN KEY (matchid) REFERENCES game(id),
    FOREIGN KEY (teamid) REFERENCES eteam(id)
);

-- Remplissage des tables :
INSERT INTO game (id, mdate, stadium, team1, team2)
    VALUES (
        1001, '8 june 2012', 'National Stadium, Warsaw', 'POL', 'GRE',
        1002, '8 june 2012', 'Stadion Miejski (Wroclaw)', 'RUS', 'CZE',
    )

-- Remplissage des tables : 
INSERT INTO eteam (id, teamname, coach)
	VALUES
	('POL', 'Poland', 'Franciszek Smuda'),
	('RUS', 'Russia', 'Dick Advocaat'),
	('CZE', 'Czech Republic', 'Michal Bilek'),
	('GRE', 'Greece', 'Fernando Santos');

INSERT INTO game (id, mdate, stadium, team1, team2)
	VALUES
	('1001', '2012-06-08', 'National Stadium Warsaw', 'POL', 'GRE'),
	('1002', '2012-06-08', 'Stadion MiejskiRUSCZE (Wroclaw)', 'RUS', 'CZE'),
	('1003', '2012-06-12', 'Stadion Miejski (Wroclaw)', 'GRE', 'CZE'),
	('1004', '2012-06-12', 'National Stadium Warsaw', 'POL', 'GRE');

INSERT INTO goal (matchid, teamid, player, gtime)
	VALUES
	('1001', 'POL', 'Robert Lewandowski', 17),
	('1001', 'GRE', 'Dimitris Salpingidis', 51),
	('1002', 'RUS', 'Alan Dzagoev', 15),
	('1002', 'RUS', 'Roman Pavlyuchenko', 82);


'''
Analyse de la cardinalité : 
game 1..1 et goal 0..* : pour 1 but, il y a un match. Pour 1 match, il y a de 0 à plusieurs buts.
game 0..* et eteam 1..1 : pour chaque match, il y a une équipe. Pour une équipe il y a de 0 à plusieurs matchs.
goal 0..* et eteam 1..1 : pour chaque but il y a une équipe. Pour chaque équipe il y a de zéro à plusieurs buts.  
'''


-- Afin de mettre à jour la base de donnée, j'apporte des modifications aux informations déjà entrées :
UPDATE game SET stadium = 'National Stadium Warsaw' WHERE id=1001;
UPDATE game SET stadium = 'Stadion MiejskiRUSCZE (Wroclaw)' WHERE id=1002;
UPDATE game SET stadium = 'National Stadium Warsaw', team2='RUS' WHERE id=1004;

-- Mise à jour avec le bon nombre de match, suite à la récupération de la base de donnée en ligne : 
INSERT INTO game (id, mdate, stadium, team1, team2)
VALUES
    (1005, '2012-06-16', 'Stadion Miejski (Wroclaw)', 'CZE', 'POL'),
    (1006, '2012-06-16', 'National Stadium, Warsaw', 'GRE', 'RUS'),
    (1007, '2012-06-09', 'Metalist Stadium', 'NED', 'DEN'),
    (1008, '2012-06-09', 'Arena Lviv', 'GER', 'POR'),
    (1009, '2012-06-13', 'Arena Lviv', 'DEN', 'POR'),
    (1010, '2012-06-13', 'Metalist Stadium', 'NED', 'GER'),
    (1011, '2012-06-17', 'Metalist Stadium', 'POR', 'NED'),
    (1012, '2012-06-17', 'Arena Lviv', 'DEN', 'GER'),
    (1013, '2012-06-10', 'PGE Arena Gdansk', 'ESP', 'ITA'),
    (1014, '2012-06-10', 'Stadion Miejski (Poznan)', 'IRL', 'CRO'),
    (1015, '2012-06-14', 'Stadion Miejski (Poznan)', 'ITA', 'CRO'),
    (1016, '2012-06-14', 'PGE Arena Gdansk', 'ESP', 'IRL'),
    (1017, '2012-06-18', 'PGE Arena Gdansk', 'CRO', 'ESP'),
    (1018, '2012-06-18', 'Stadion Miejski (Poznan)', 'ITA', 'IRL'),
    (1019, '2012-06-11', 'Donbass Arena', 'FRA', 'ENG'),
    (1020, '2012-06-11', 'Olimpiyskiy National Sports Complex', 'UKR', 'SWE'),
    (1021, '2012-06-15', 'Donbass Arena', 'UKR', 'FRA'),
    (1022, '2012-06-15', 'Olimpiyskiy National Sports Complex', 'SWE', 'ENG'),
    (1023, '2012-06-19', 'Donbass Arena', 'ENG', 'UKR'),
    (1024, '2012-06-19', 'Olimpiyskiy National Sports Complex', 'SWE', 'FRA'),
    (1025, '2012-06-21', 'National Stadium, Warsaw', 'CZE', 'POR'),
    (1026, '2012-06-22', 'PGE Arena Gdansk', 'GER', 'GRE'),
    (1027, '2012-06-23', 'Donbass Arena', 'ESP', 'FRA'),
    (1028, '2012-06-24', 'Olimpiyskiy National Sports Complex', 'ENG', 'ITA'),
    (1029, '2012-06-27', 'Donbass Arena', 'POR', 'ESP'),
    (1030, '2012-06-28', 'National Stadium, Warsaw', 'GER', 'ITA'),
    (1031, '2012-07-01', 'Olimpiyskiy National Sports Complex', 'ESP', 'ITA');

-- Ajout des buts :
INSERT INTO goal (matchid, teamid, player, gtime)
VALUES
    (1002, 'RUS', 'Alan Dzagoev', 79),
    (1002, 'RUS', 'Roman Shirokov', 24),
    (1002, 'CZE', 'Václav Pilar', 52),
    (1003, 'GRE', 'Theofanis Gekas', 53),
    (1003, 'CZE', 'Petr Jirácek', 3),
    (1003, 'CZE', 'Václav Pilar', 6),
    (1004, 'POL', 'Jakub Blaszczykowski', 57),
    (1004, 'RUS', 'Alan Dzagoev', 37),
    (1005, 'CZE', 'Petr Jirácek', 72),
    (1006, 'GRE', 'Giorgos Karagounis', 45),
    (1007, 'DEN', 'Michael Krohn-Dehli', 24),
    (1008, 'GER', 'Mario Gómez', 72),
    (1009, 'DEN', 'Nicklas Bendtner', 41),
    (1009, 'DEN', 'Nicklas Bendtner', 80),
    (1009, 'POR', 'Pepe (footballer born 1983)', 24),
    (1009, 'POR', 'Hélder Postiga', 36),
    (1009, 'POR', 'Silvestre Varela', 87),
    (1010, 'NED', 'Robin van Persie', 73),
    (1010, 'GER', 'Mario Gómez', 24),
    (1010, 'GER', 'Mario Gómez', 38),
    (1011, 'POR', 'Cristiano Ronaldo', 28),
    (1011, 'POR', 'Cristiano Ronaldo', 74),
    (1011, 'NED', 'Rafael van der Vaart', 11),
    (1012, 'DEN', 'Michael Krohn-Dehli', 24),
    (1012, 'GER', 'Lukas Podolski', 19),
    (1012, 'GER', 'Lars Bender', 80),
    (1013, 'ESP', 'Cesc Fàbregas', 64),
    (1013, 'ITA', 'Antonio Di Natale', 61),
    (1014, 'IRL', 'Sean St Ledger', 19),
    (1014, 'CRO', 'Mario Mandžukic', 3),
    (1014, 'CRO', 'Mario Mandžukic', 49),
    (1014, 'CRO', 'Nikica Jelavic', 43),
    (1015, 'ITA', 'Andrea Pirlo', 39),
    (1015, 'CRO', 'Mario Mandžukic', 72),
    (1016, 'ESP', 'Fernando Torres', 4),
    (1016, 'ESP', 'Fernando Torres', 70),
    (1016, 'ESP', 'David Silva', 49),
    (1016, 'ESP', 'Cesc Fàbregas', 83),
    (1017, 'ESP', 'Jesús Navas', 88),
    (1018, 'ITA', 'Antonio Cassano', 35),
    (1018, 'ITA', 'Mario Balotelli', 90),
    (1019, 'FRA', 'Samir Nasri', 39),
    (1019, 'ENG', 'Joleon Lescott', 30),
    (1020, 'UKR', 'Andriy Shevchenko', 55),
    (1020, 'UKR', 'Andriy Shevchenko', 62),
    (1020, 'SWE', 'Zlatan Ibrahimovic', 52),
    (1021, 'FRA', 'Jérémy Ménez', 53),
    (1021, 'FRA', 'Yohan Cabaye', 56),
    (1022, 'SWE', 'Glen Johnson (English footballer)', 49),
    (1022, 'SWE', 'Olof Mellberg', 59),
    (1022, 'ENG', 'Andy Carroll', 23),
    (1022, 'ENG', 'Theo Walcott', 64),
    (1022, 'ENG', 'Danny Welbeck', 78),
    (1023, 'ENG', 'Wayne Rooney', 48),
    (1024, 'SWE', 'Zlatan Ibrahimovic', 54),
    (1024, 'SWE', 'Sebastian Larsson', 90),
    (1025, 'POR', 'Cristiano Ronaldo', 79),
    (1026, 'GER', 'Philipp Lahm', 39),
    (1026, 'GER', 'Sami Khedira', 61),
    (1026, 'GER', 'Miroslav Klose', 68),
    (1026, 'GER', 'Marco Reus', 74),
    (1026, 'GRE', 'Georgios Samaras', 55),
    (1026, 'GRE', 'Dimitris Salpingidis', 89),
    (1027, 'ESP', 'Xabi Alonso', 19),
    (1027, 'ESP', 'Xabi Alonso', 90),
    (1030, 'GER', 'Mesut Özil', 90),
    (1030, 'ITA', 'Mario Balotelli', 20),
    (1030, 'ITA', 'Mario Balotelli', 36),
    (1031, 'ESP', 'David Silva', 14),
    (1031, 'ESP', 'Jordi Alba', 41),
    (1031, 'ESP', 'Fernando Torres', 84),
    (1031, 'ESP', 'Juan Mata', 88);

-- Vérification que tous les buts sont biens joints aux joueurs et aux équipes avec les tables goal et game ; 
SELECT g.matchid, g.teamid, g.player, m.team1, m.team2
FROM goal g
JOIN game m ON g.matchid = m.id
WHERE g.teamid NOT IN (m.team1, m.team2);

-- Afficher tous les buts marqué par l'allemagne avec le numéro de match et le nom du joueur :
SELECT matchid, player
FROM goal
WHERE teamid = 'GER';

-- Affiche les colonnes id, stadium, team1, team2 pour l'id 1012 :
SELECT id, stadium, team1, team2
FROM game WHERE id=1012;

-- Affiche les colonnes player, teamid, stadium, mdate pour tous les buts marqué par l'allemagne : 
SELECT g.player, g.teamid, m.stadium, m.mdate
FROM goal g
JOIN game m ON (matchid=id)
WHERE teamid = 'GER';

-- Afficher team1 team2 et player  pour chaque but marqué par un joueur qui s'appelle Mario : 
SELECT m.team1, m.team2, g.player
FROM goal g 
JOIN game m ON (id=matchid)
WHERE player LIKE '%Mario%';


-- Requête de jointure entre la table goal et eateam sur les clé ID et TEAMID :
SELECT * 
FROM goal 
JOIN eteam ON (teamid=id)

-- afficher player, teamid, coach, gtime pour tous les buts marqués dans les 10 premières minutes des
matchs :
SELECT player, teamid, coach, gtime
FROM goal 
JOIN eteam ON (teamid=id)
WHERE gtime<11;

-- afficher les dates des matches ainsi que le nom de l'équipe dont "Fernando Santos" était le coach de l’équipe team1 :
SELECT mdate, teamname, coach
FROM eteam 
JOIN game ON (id=team1)
WHERE coach = 'Fernando Santos';

-- Afficher la liste des joueurs pour chaque but marqué lors d'un match dont le stade était le “National Stadium, Warsaw :
SELECT g.player
FROM goal g
JOIN game m ON (id=matchid)
WHERE stadium = 'National Stadium, Warsaw';

-- Afficher le nombre total de buts marqués pour chaque équipe de la table goal :
SELECT g.teamid, COUNT(*) AS nb_buts
FROM  goal g 
GROUP BY g.teamid
ORDER BY nb_buts ASC;

-- Afficher les stades et le nombre de buts marqués dans chacun des stades de la jointure de game-goal :
SELECT m.stadium, COUNT(g.gtime) AS nb_buts
FROM goal g 
JOIN game m ON (matchid=id)
GROUP BY g.teamid
ORDER BY nb_buts ASC;

-- Afficher l'id du match, la date du match et le nombre de buts marqués par "FRA" :
SELECT g.matchid, m.mdate, COUNT(*) as nb_buts 
FROM goal g
JOIN game m ON (matchid=id) 
WHERE g.teamid = 'FRA'
GROUP BY g.matchid, m.mdate;
-- Création de la base de donnée : 
CREATE DATABASE IF NOT EXISTS SomeCompany;
USE SomeCompany

-- Création des tables : 
CREATE TABLE IF NOT EXISTS Employees(
    employee_id INT,
    first_name VARCHAR(255),
    last_name VARCHAR (255),
    birthdate DATE,
    position VARCHAR(255),
    PRIMARY KEY (employee_id),
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

CREATE TABLE IF NOT EXISTS Departments(
    department_id INT,
    department_name VARCHAR(255),
    department_head VARCHAR (255),
    location VARCHAR(255),
    PRIMARY KEY (department_id)
);

-- Afin de créer les tables, nou ajoutons la foreign key après la créatio de celles ci : 
ALTER TABLE Departments MODIFY department_head INT;
ALTER TABLE Departments 
	ADD FOREIGN KEY (department_head) REFERENCES Employees(employee_id);


-- Pour remplir la table Employees, il faut d'abord que la table Departments puisse fournir un numéro  de départmement. Hors il faut un numéro d'employé pour remplir cette table Departments. Je choisi donc de ne remplir que partiellement la table Departments (sans le numéro d'employés) afin de créer les employés.

-- Remplissage partiel de la table Departments :
INSERT INTO Departments (department_id, department_name, location)
    VALUES
    (1, 'IT', 'Headquarters'),
    (2, 'Project Management', 'Branch Office West'),
    (3, 'Human Resources', 'Branch Office East');

-- Remplissage de la table Employees
INSERT INTO Employees (employee_id, first_name, last_name, birthdate, position, department_id)
    VALUES
    (1,  'John',    'Doe',      '1990-05-15', 'Software Engineer',      1),
    (2,  'Jane',    'Smith',    '1985-08-20', 'Project Manager',        2),
    (3,  'Mike',    'Johnson',  '1992-03-10', 'Data Analyst',           1),
    (4,  'Emily',   'Brown',    '1988-12-03', 'UX Designer',            1),
    (5,  'Alex',    'Williams', '1995-06-28', 'Software Developer',     1),
    (6,  'Sarah',   'Miller',   '1987-09-18', 'HR Specialist',          3),
    (7,  'Ethan',   'Clark',    '1991-02-14', 'Database Administrator', 1),
    (8,  'Olivia',  'Garcia',   '1984-07-22', 'Marketing Manager',      2),
    (9,  'Emilia',  'Clark',    '1986-01-12', 'HR Manager',             3),
    (10, 'Daniel',  'Taylor',   '1993-11-05', 'Systems Analyst',        1),
    (11, 'William', 'Lee',      '1994-08-15', 'Software Engineer',      1),
    (12, 'Sophia',  'Baker',    '1990-06-25', 'IT Manager',             2);

-- Enfin UPDATE de la table Departments : 
UPDATE Departments SET department_head = 11 WHERE department_id = 1;
UPDATE Departments SET department_head = 2 WHERE department_id = 2;
UPDATE Departments SET department_head = 6 WHERE department_id = 3;

-- Maintenant que toutes les clé sont créées, nous allons créer la table projet : 
CREATE TABLE IF NOT EXISTS Projects(
    project_id INT,
    project_name_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    PRIMARY KEY (project_id)
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

-- Pour le cas où des valeurs NON NULL soient exigées dans chaque colonnes, nous contournons le problème des manières suivantes :
--1) Désactiver temporairement la vérification des clés étrangères : 
SET FOREIGN_KEY_CHECKS = 0;   -- MySQL ne vérifie plus les clés étrangères
INSERT INTO Departments ...;  -- department_head = 11, alors que l'employé 11 n'existe pas encore
INSERT INTO Employees ...;
SET FOREIGN_KEY_CHECKS = 1;   -- on réactive la vérification : ATTENTION : la cohérence des données n'est pas vérifiée après coup.
--2) Ajouter des clés étrangères APRES le chargement des données avec ALTER TABLE... ADD FOREIGN KEY
--3) Postgree SQL propose une vérification différée : on crée 2 tables d'un coup, la vérif est faites après. Cela n'existe pas chez MySQL.

-- Récupération des noms et des postes de tous les employés :
SELECT last_name, first_name, position
FROM Employees;

-- Mettre à jour le poste d’un employé dans la table Employees.
UPDATE Employees SET position = 'UX Designer' WHERE employee_id = 1;


--​ Supprimez un employé de la table Employees.
DELETE FROM Employees WHERE employee_id = 1;

--Affichez le nom, le département et le bureau de chaque employé.
SELECT e.first_name, d.department_name, d.location
FROM  Employees e
JOIN Departments d ON (e.department_id = d.department_id)
GROUP BY e.first_name, d.department_name, d.location;

-- Affichez, à l’aide d’un filtre, les membres de l’équipe IT, puis lemanagement, puis les ressources humaines :
SELECT e.first_name, e.last_name, d.department_name
FROM Employees e
JOIN Departments d ON (e.department_id = d.department_id)
ORDER BY d.department_id;


-- Affichez les départements de SomeCompany dans l’ordre alphabétique, avec les managers respectifs de chaque département :
SELECT d.department_name, e.last_name, e.first_name, e.position 
FROM Departments d
JOIN Employees e ON (e.department_id = d.department_id) 
WHERE e.position LIKE '%manager%'
ORDER BY department_name;


-- ​Ajoutez un nouveau département à la table Department (Marketing peut-être?), ajoutez ou mettez à jour les employés de ce nouveau département.
INSERT INTO Departments (department_id, department_name, location)
    VALUES
    (4, 'IT', 'Marketing');


-- ​Créez une nouvelle table Project : project_id (INT, PK), project_name (VARCHAR), start_date (DATE), end_date (DATE), departement_id (INT, FK). Ajoutez des observations à cette nouvelle table, analysez la productivité des départements en IT et du nouveau département créé précédemment :
INSERT INTO Projects (project_id, project_name, start_date, end_date, department_id)
    VALUES
        -- IT (id 1)
        (1, 'Chat bot fabrication',   '2026-01-01', '2026-05-01', 1),
        (2, 'Migration serveurs',     '2025-10-01', '2026-02-15', 1),
        (3, 'Refonte base clients',   '2026-03-01', '2026-09-30', 1),
        (4, 'Sécurité réseau',        '2026-09-01', NULL,         1),  -- en cours
        -- Project Management (id 2 et 3)
        (5, 'Chat bot création',      '2026-01-01', '2026-05-01', 2),
        (6, 'Chat bot team',          '2025-09-01', '2026-11-01', 3),
        -- Marketing (id 4)
        (7, 'Chat bot communication', '2026-04-01', '2026-11-01', 4),
        (8, 'Campagne salon 2027',    '2026-10-15', '2027-03-01', 4);  -- en cours (fin future)


-- Analyse du projet. Ici COALESCE permet d'écrire une valeur à la place de NULL pour les périodes qui n'ont pas de dates de fin : 
SELECT p.project_name,
COALESCE(DATEDIFF(p.end_date, p.start_date), 'En cours') AS temps_projets
FROM Projects p;

-- Exemple d'analyse de productivité :
SELECT 
	p.project_name, 
	d.department_name,
	COUNT(e.employee_id) AS `Nb_required_employee(s)`,
	COALESCE(DATEDIFF(p.end_date, p.start_date), 'En cours') AS duree_projet
FROM Projects p
JOIN Departments d ON (d.department_id=p.department_id)
-- Le left join sert à ce que les enregistrement de la table de gauche (ici Projects) apparaissent quand même, même si il n'y a aucun employé associé au projet.
LEFT JOIN Employees e ON (e.department_id = d.department_id)
GROUP BY p.project_id, p.project_name, d.department_name;
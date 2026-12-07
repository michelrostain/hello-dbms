-- Création base de donnée Students :
CREATE DATABASE IF NOT EXISTS students;
USE students;
CREATE TABLE students(
	student_id INT PRIMARY KEY, 
	first_name VARCHAR(50),
	last_name VARCHAR(50),
	age INT,
	grade VARCHAR(2)
	);

-- Création des étudiants : 
USE `students`;
INSERT INTO `students`(student_id, first_name, last_name, age, grade)
VALUES
(1, 'Alice', 'Johnson', 22, 'A+'),
(2, 'Bob', 'Smith', 20, 'B'),
(3, 'Charlie', 'Williams', 21, 'C'),
(4, 'David', 'Brown', 23, 'B+'),
(5, 'Eva', 'Davis', 19, 'A'),
(6, 'Franck', 'Johns', 22, 'C+');


-- Afficher les colonnes de la table : 
SHOW COLUMNS FROM  students ;

-- Afficher les élèves de plus de 20 ans :
SELECT * FROM students WHERE age>20 ;

-- Afficher les éléments de la table avec un classement par les éléments d'une colonne : 
SELECT * FROM students ORDER BY grade ;


-- Afficher certain éléments de la table : 
SELECT first_name FROM students WHERE first_name  LIKE 'd%' ;
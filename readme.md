# **dbms**    

## **Veille technologique**      
A) <u>Qu'est ce qu'une donnée ?</u>      
Une donnée est ce qui est connu et qui sert de point de départ à un raisonnement ayant pour objet la détermination d'une solution à un problème en relation avec cette donnée.     

B) <u>Quels sont les critères de mesures de qualité d'une donnée ?</u>      
Cela désigne l'adéquation d'un ensemble de données à l'usage prévu par ses utilisateurs.

C) <u>Définition de Data Lake, Data Warehouse et Lake House</u>    
Datalake : méthode de stockage de données massives dans leur format d'origine ou très peu transformées. Stockage rapide et volumineux de données hétérogènes.   
Datawarehouse : base de donnée qui organise et structure les données provenant de bases de données opérationnelles.    
lake house : espace de réception et de traitement des données issues d'un datalake.     

D) <u>Système de gestion d'une base de données</u>     
C'est un système qui permet de stocker, manipuler et gérer des données issues d'une base de données. Cela permet d'inscrire, de retrouver, de modifier, de trier, de transformer, d'afficher les informations de la base de données.     
Ce sont des systèmes indépendants de l'usage qui est fait des bases de données.     
On accède au données grâce à un langage de communication, par exemple SQL : 

<img src="image/SGBD.png" alt="diagramme_DGBD" width=500>     

Ici l'utilisateur communique en SQL au SGBD, qui lui même interagit avec la base de donnée, pour afficher dans une app les données de manière hiérarchisée, en fonction de ce que le SGBD lui a transmis.     

E) <u>Base de donnée relationnelle et non relationnelle</u>     
<i>Base de donnée relationnelle :</i> c'est une base de données dans laquelle l'information est organisée en tableaux à deux dimensions qui sont appelés "tables" et qui utilise des clés primaires non redondantes et non nulles.   
Les liens existants entre les informations (enregistrements) sont stockés sous forme de clés primaires et de clés étrangères.     

<i>Base de données non relationnelle (NoSQL : Not only SQL) :</i> elles ne reposent pas sur une schéma de tables qui ont des relations entre elles. Cela permet de lier des données dans un seul document (par exemple des commandes passées par un client). Il suffit d'une ligne de commande pour ajouter une donnée : par exemple une photo est ajouté à la commande d'un client, en une ligne de commande on ajoute dans l'objet `JSON` (qui contient la totalité des informations) l'adresse de la photo sur le serveur.
Les bases de données non relationnelles permettent de regrouper facilement des informations de structures variées dans un même document, sans schéma fixe. En contrepartie, une information recopiée dans plusieurs documents doit être mise à jour partout, et la base ne garantit pas que ce soit fait.     

F) <u>Clé primaire et clé étrangère</u>     
Clé primaire : dans une base de donnée  relationnelle, c'est la donnée (colonne ou ensemble de colonnes) qui permet d'identifier de manière unique un enregistrement dans une table.     
Clé étrangère : elle permet de référencer une colonne ou un ensemble de colonnes d'une table en fonction d'une colonne ou d'un ensemble de colonnes d'une autre table.    
Par exemple prenons le cas d'une fourmilière : chaque fourmis a une clé primaire qui l'identifie en tant qu'individu, en revanche une clé étrangère est attribuée à chaque fourmis pour déterminer si elle fait partie de la catégorie "combattante" ou "cueilleuse".     

G) <u>Propriété ACID</u>     
Les propriété ACID sont les suivante :      
- Atomicité : une opération ou une suite d'opération qui sont exécutées d'une seule traite, qui ne peut être divisé.      
- Cohérence : capacité d'un système de refléter sur une donnée les modifications effectuées sur les copies de cette données.    
- Isolation : garantit que des transactions simultanées sur les mêmes données ne se perturbent pas, comme si elles s'étaient exécutées l'une après l'autre, sans fixer d'ordre de priorité entre elles.
- Durabilité : garantie qu'une transaction informatique qui a été confirmée survit de façon permanente. Par exemple réservation d'une chambre d'hôtel.     
<br>
<br>
- Transaction informatique : suite d'opération qui font passer la base de donnée d'un état A à un état B, suivant les propriété ACID.     
<br>
<br>
H) <u>Méthode Merise et UML</u>     
Méthode Merise : méthode d'analyse, de conception et de gestion de projet informatique. Cela permet de normaliser et structurer la conception des systèmes d'information.     

<img src="image/merise.png" alt="diagramme_DGBD" width=500><br>       
<i>Méthode Merise</i>     
<br>
<br>
UML : Langage de Modelisation Unifié. C'est un langage de modélisation graphique à base de pictogrammes.       
Il permet de visualiser un plan directeur d'architecture d'éléments, par exemple des activités, des processus métiers et des schémas de base de données.    
<br>
<br>
<img src="image/UML.jpg" alt="diagramme_UML" width=500><br>           
<i>Exemple de diagramme UML</i> 
<br>
<br>     

I) <u>Langage SQL</u>     
<i>SQL :</i> Structured Query Language. C'est un langage informatique qui permet de communiquer à un SGBD relationnel une ou des actions à produire avec les données. Ce langage sert  aussi à créer la structure, (tables, colonnes, clés), à gérer les droits d'accès et à piloter les transactions. C'est un langage déclaratif : on écrit le résultat qu'on veut (on n'a pas besoin d'écrire chaque étape de la réalisation de la requête, c'est le SGBD qui décide grâce à son optimiseur la manière de s'y prendre. Par exemple avec la présence ou non d'un index et de la pertinence de l'utilisation de celui ci).     
<br>
<img src="image/sql.jpg" alt="diagramme_UML" width=500>       
<i>Le langage SQL</i>      
<br>
<br>     

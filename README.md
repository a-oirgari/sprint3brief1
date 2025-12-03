# Unity Care Clinic – Projet Base de Données SQL

Ce projet a pour objectif de concevoir, modéliser et manipuler une base de données complète destinée à la gestion d’un système hospitalier : Unity Care Clinic.
Il couvre la création du schéma, l’implémentation des tables, ainsi qu’une série d’exercices SQL allant des opérations fondamentales aux requêtes avancées.

## 🏥 🎯 Objectif du Projet

Développer une base de données performante, fiable et bien structurée, permettant de gérer efficacement :

Les départements et le personnel (médecins, équipe administrative)

Les patients

Les admissions

La gestion des chambres

Les rendez-vous

Les médicaments et prescriptions

Cette base de données constitue le socle d’un système de gestion hospitalière complet.

### 🛠️ Contenu Technique du Projet
✔️ Schéma de Base de Données

Le projet repose sur un schéma relationnel comprenant différentes entités (Patients, Doctors, Departments, Appointments, Rooms, etc.).
Chaque table inclut les clés primaires, étrangères et contraintes nécessaires pour assurer l’intégrité référentielle.

🧪 Exercices SQL Réalisés

Le projet inclut 20 exercices SQL couvrant un large éventail de fonctionnalités, ainsi que 5 exercices bonus avancés.

📚 Liste des Exercices
🔹 1. CRUD Operations

Insérer un nouveau patient nommé Alex Johnson, né le 15 juillet 1990, sexe masculin, téléphone : 1234567890.

🔹 2. SELECT – Lecture des données

Récupérer tous les départements avec leurs emplacements.

🔹 3. ORDER BY

Lister les patients triés par date de naissance (ordre croissant).

🔹 4. DISTINCT

Obtenir la liste unique des sexes enregistrés dans la table patients.

🔹 5. LIMIT

Récupérer les 3 premiers médecins.

🔹 6. WHERE

Récupérer les patients nés après l’année 2000.

🔹 7. Opérateurs Logiques (AND/OR)

Récupérer les médecins des départements Cardiology et Neurology.

🔹 8. Special Operators (BETWEEN)

Lister les admissions du 1er au 7 décembre 2024.

🔹 9. Expressions Conditionnelles (CASE)

Ajouter une colonne indiquant la catégorie d’âge : Enfant, Adulte, Senior.

🔹 10. Fonctions d’Agrégation

Compter le nombre total de rendez-vous.

🔹 11. COUNT + GROUP BY

Compter le nombre de médecins par département.

🔹 12. AVG

Calculer l’âge moyen des patients.

🔹 13. MAX

Obtenir la date/heure du dernier rendez-vous enregistré.

🔹 14. SUM

Calculer le total des admissions par chambre.

🔹 15. Constraints

Récupérer les patients dont l’email est vide.

🔹 16. Jointure (INNER JOIN)

Lister les rendez-vous avec noms des médecins et des patients.

🔹 17. DELETE

Supprimer tous les rendez-vous avant 2024.

🔹 18. UPDATE

Renommer le département Oncology en Cancer Treatment.

🔹 19. HAVING

Lister les sexes ayant au moins 2 patients.

🔹 20. Vue

Créer une vue affichant toutes les admissions actives.

#### ⭐ Bonus – Jointures Avancées (5 requêtes)

Les exercices bonus permettent d'approfondir :

Les jointures multiples

Les relations complexes entre plusieurs tables

Les cas d’usage réels d’un système hospitalier

📁 Structure du Projet
/UnityCareClinic
│── script1.sql            → création des tables
│── script2.sql            → données d'exemple
│── data.sql               → les 20 exercices SQL et les exercises du bonus
│── README.md              → documentation du projet

##### 🚀 Compétences Démontrées

Modélisation de base de données relationnelle

Manipulation SQL (CRUD, SELECT avancé)

Jointures simples et complexes

Création de vues, utilisation de GROUP BY / HAVING

Gestion des contraintes et intégrité référentielle

# 👨‍💻 Auteur

Projet réalisé par OIRGARI AbDERRAHMAN dans le cadre de la formation Unity Care Clinic SQL Project.
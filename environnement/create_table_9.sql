
/**************************************************************************************
************** COMMENT CRÉER UNE TABLE (SECTION 2) (VIDÉO 9) ************************
// create_table_09
**************************************************************************************/

/*
LANGAGE NATUREL

Je veux recréer la base de données BDD01, qui a été supprimée
dans l'exercice précédent.

Je veux ensuite créer une table appelée Ma_Table3
dans cette base de données.

La table contiendra deux colonnes :

- Nom : jusqu'à 200 caractères.
- Prenom : jusqu'à 200 caractères.

NOTE :
Cet exercice suppose que BDD01 n'existe plus.
*/


----------------------------------------------------------------------------------
-- 1. CRÉER LA BASE DE DONNÉES BDD01
----------------------------------------------------------------------------------

-- USE master sélectionne la base de données système master.
-- CREATE DATABASE permet de créer une nouvelle base de données.
-- GO sépare les lots d'instructions dans SSMS.

USE master;
GO

CREATE DATABASE BDD01;
GO


/*
==============================================================================
RÉSULTAT ATTENDU : CRÉATION DE BDD01
==============================================================================

Onglet Messages :

Commands completed successfully.

EXPLICATION :

La base de données BDD01 a été créée avec succès,
si aucune erreur n'a été signalée.

==============================================================================
FIN DU RÉSULTAT ATTENDU
==============================================================================
*/


----------------------------------------------------------------------------------
-- 2. VÉRIFIER LA CRÉATION DE LA BASE
----------------------------------------------------------------------------------

-- Je veux vérifier que BDD01 existe dans SQL Server.

SELECT name
FROM sys.databases
WHERE name = 'BDD01';


/*
==============================================================================
RÉSULTAT ATTENDU : VÉRIFICATION DE BDD01
==============================================================================

name
--------
BDD01

EXPLICATION :

SQL Server retourne le nom BDD01, ce qui confirme
que la base existe et est visible pour l'utilisateur.

==============================================================================
FIN DU RÉSULTAT ATTENDU
==============================================================================
*/


----------------------------------------------------------------------------------
-- 3. SÉLECTIONNER LA BASE DE DONNÉES BDD01
----------------------------------------------------------------------------------

-- USE BDD01 sélectionne la base dans laquelle
-- nous allons créer la table Ma_Table3.

USE BDD01;
GO


----------------------------------------------------------------------------------
-- 4. CRÉER LA TABLE Ma_Table3
----------------------------------------------------------------------------------

/*
DESCRIPTION DE LA REQUÊTE

- CREATE TABLE permet de créer une table.

- dbo est le schéma auquel appartient la table.

- Nom VARCHAR(200) permet de stocker un nom
  contenant jusqu'à 200 caractères.

- Prenom VARCHAR(200) permet de stocker un prénom
  contenant jusqu'à 200 caractères.

- La table ne contient aucune donnée au moment
  de sa création.
*/

CREATE TABLE dbo.Ma_Table3
(
    Nom VARCHAR(200),
    Prenom VARCHAR(200)
);
GO


/*
==============================================================================
RÉSULTAT ATTENDU : CRÉATION DE Ma_Table3
==============================================================================

Onglet Messages :

Commands completed successfully.

EXPLICATION :

La table Ma_Table3 a été créée dans BDD01.

Elle contient deux colonnes, mais aucune ligne de données.

==============================================================================
FIN DU RÉSULTAT ATTENDU
==============================================================================
*/


----------------------------------------------------------------------------------
-- 5. VÉRIFIER LA STRUCTURE DE LA TABLE
----------------------------------------------------------------------------------

-- Afficher le nom, le type et la longueur des colonnes.

SELECT COLUMN_NAME,
       DATA_TYPE,
       CHARACTER_MAXIMUM_LENGTH
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'dbo'
  AND TABLE_NAME = 'Ma_Table3'
ORDER BY ORDINAL_POSITION;


/*
==============================================================================
RÉSULTAT ATTENDU : STRUCTURE DE Ma_Table3
==============================================================================

COLUMN_NAME    DATA_TYPE    CHARACTER_MAXIMUM_LENGTH
-------------  -----------  ------------------------
Nom            varchar      200
Prenom         varchar      200

EXPLICATION :

La table contient deux colonnes.

Chaque colonne peut stocker jusqu'à 200 caractères.

==============================================================================
FIN DU RÉSULTAT ATTENDU
==============================================================================
*/


----------------------------------------------------------------------------------
-- 6. CONSULTER LES DONNÉES DE LA TABLE
----------------------------------------------------------------------------------

SELECT *
FROM dbo.Ma_Table3;


/*
==============================================================================
RÉSULTAT ATTENDU : CONSULTATION DE Ma_Table3
==============================================================================

Nom                 Prenom
------------------  ------------------
(Aucune ligne)

EXPLICATION :

La table existe, mais aucune donnée n'a encore été insérée.

CREATE TABLE crée la structure.

INSERT INTO permettra d'ajouter des enregistrements.

==============================================================================
FIN DU RÉSULTAT ATTENDU
==============================================================================
*/


----------------------------------------------------------------------------------
-- CONCLUSION : CRÉATION D'UNE TABLE
----------------------------------------------------------------------------------

/*
- CREATE DATABASE permet de créer une base de données.

- USE permet de sélectionner la base de données de travail.

- CREATE TABLE permet de créer une table.

- VARCHAR(200) définit la longueur maximale
  d'une colonne de texte.

- INFORMATION_SCHEMA.COLUMNS permet de consulter
  les informations sur les colonnes d'une table.

- SELECT * permet de consulter les données d'une table.

- GO permet de séparer les lots d'instructions dans SSMS.


BILAN :

Nous avons créé la base de données BDD01.

Nous avons ensuite créé la table dbo.Ma_Table3
contenant deux colonnes : Nom et Prenom.

La table est maintenant prête à recevoir des données
avec une instruction INSERT INTO.
*/

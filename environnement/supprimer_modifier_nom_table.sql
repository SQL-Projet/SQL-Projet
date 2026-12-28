
/**************************************************************************************
**** RENOMMER ET SUPPRIMER UNE TABLE (SECTION 2) (VIDÉO 10) **************************
//supprimer_modifier_nom_table
**************************************************************************************/

/*
LANGAGE NATUREL

Je veux renommer la table Ma_Table3 en Ma_Table8.

Je veux ensuite vérifier que le nouveau nom apparaît
dans la liste des tables.

Finalement, je veux supprimer Ma_Table8 et vérifier
qu'elle n'existe plus dans la base de données BDD01.

PRÉREQUIS :

La base BDD01 existe.

La table dbo.Ma_Table3 a été créée dans la vidéo 9.

La table dbo.Ma_Table8 n'existe pas encore.
*/

USE BDD01;
GO


----------------------------------------------------------------------------------
-- 1. RENOMMER UNE TABLE
----------------------------------------------------------------------------------

/*
LANGAGE NATUREL

Je veux renommer la table Ma_Table3 en Ma_Table8.

DESCRIPTION DE LA REQUÊTE

- sp_rename est une procédure stockée système.

- Le premier paramètre indique le nom actuel
  de la table, y compris son schéma dbo.

- Le deuxième paramètre indique le nouveau nom.

- OBJECT précise que nous renommons un objet SQL Server.

- Le renommage ne modifie pas les données de la table.
*/

EXEC sp_rename
    'dbo.Ma_Table3',
    'Ma_Table8',
    'OBJECT';
GO


/*
==============================================================================
RÉSULTAT ATTENDU : RENOMMAGE DE LA TABLE
==============================================================================

Onglet Messages :

SQL Server peut afficher un avertissement indiquant
que le changement de nom d'un objet peut rendre
certains scripts ou certaines procédures invalides.

EXPLICATION :

La table porte maintenant le nom dbo.Ma_Table8.

Les deux colonnes Nom et Prenom sont conservées.

==============================================================================
FIN DU RÉSULTAT ATTENDU
==============================================================================
*/


----------------------------------------------------------------------------------
-- 2. VÉRIFIER LE RENOMMAGE
----------------------------------------------------------------------------------

/*
LANGAGE NATUREL

Je veux afficher les tables Ma_Table3 et Ma_Table8
pour vérifier que le changement de nom a réussi.

DESCRIPTION DE LA REQUÊTE

- INFORMATION_SCHEMA.TABLES permet de consulter les tables.

- TABLE_TYPE = 'BASE TABLE' conserve les tables ordinaires.

- TABLE_SCHEMA = 'dbo' limite la recherche au schéma dbo.

- IN permet de rechercher plusieurs noms.
*/

SELECT TABLE_SCHEMA,
       TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
  AND TABLE_SCHEMA = 'dbo'
  AND TABLE_NAME IN ('Ma_Table3', 'Ma_Table8');


/*
==============================================================================
RÉSULTAT ATTENDU : VÉRIFICATION DU RENOMMAGE
==============================================================================

TABLE_SCHEMA    TABLE_NAME
--------------  --------------
dbo             Ma_Table8

Nombre de lignes : 1

EXPLICATION :

Ma_Table8 apparaît dans le résultat.

Ma_Table3 n'apparaît plus, car elle a été renommée.

==============================================================================
FIN DU RÉSULTAT ATTENDU
==============================================================================
*/


----------------------------------------------------------------------------------
-- 3. SUPPRIMER UNE TABLE
----------------------------------------------------------------------------------

/*
LANGAGE NATUREL

Je veux supprimer définitivement la table Ma_Table8
de la base de données BDD01.

DESCRIPTION DE LA REQUÊTE

- DROP TABLE supprime une table existante.

- dbo.Ma_Table8 indique précisément la table à supprimer.

- La suppression retire la structure de la table
  ainsi que les données qu'elle contient.

ATTENTION :

Cette opération est destructive.

Dans cet exercice, Ma_Table8 est vide,
puisqu'aucune donnée n'a été insérée à la vidéo 9.
*/

DROP TABLE dbo.Ma_Table8;
GO


/*
==============================================================================
RÉSULTAT ATTENDU : SUPPRESSION DE LA TABLE
==============================================================================
*/

/*
Onglet Messages :

Commands completed successfully.

EXPLICATION :

La table dbo.Ma_Table8 a été supprimée de BDD01.

Ses colonnes Nom et Prenom n'existent plus
dans cette table, puisque la
*/

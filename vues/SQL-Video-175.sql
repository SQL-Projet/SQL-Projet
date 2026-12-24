/**************************************************************************************
 * LISTER, RENOMMER, MODIFIER ET SUPPRIMER UNE VUE (SECTION 29) (VIDÉO 175)
 **************************************************************************************/

/*
LANGAGE NATUREL
Je veux modifier dbo.Simple_vue en remplaçant le filtre Sexe = 'M' par
Sexe = 'F', consulter son résultat, la renommer simple_vue02, afficher
les vues existantes, puis la supprimer et vérifier sa disparition.

PRÉREQUIS
- La base BDD contient dbo.Contact (18 lignes dans les données fournies).
- dbo.Simple_vue a déjà été créée pendant la vidéo 174.
- Exécuter les étapes dans l'ordre. Les résultats utilisent les données fournies.
- Sans ORDER BY, l'ordre des lignes n'est pas garanti.
*/

USE BDD;
GO

----------------------------------------------------------------------------------
-- 1. MODIFIER UNE VUE
----------------------------------------------------------------------------------

/*
DESCRIPTION
- ALTER VIEW modifie la définition d'une vue existante.
- COUNT(*) compte les contacts de chaque groupe.
- WHERE conserve les contacts féminins nés en 1976.
- GROUP BY regroupe les contacts par sexe et date de naissance.
*/

ALTER VIEW dbo.Simple_vue
AS
SELECT COUNT(*) AS Total,
       Sexe,
       Date_de_naissance
FROM dbo.Contact
WHERE YEAR(Date_de_naissance) = 1976
  AND Sexe = 'F'
GROUP BY Sexe,
         Date_de_naissance;
GO

-- Consulter les données de la vue modifiée.
SELECT *
FROM dbo.Simple_vue;

/*
==============================================================================
RÉSULTAT ATTENDU : SIMPLE_VUE APRÈS MODIFICATION (1 LIGNE)
==============================================================================
Total  Sexe  Date_de_naissance
1      F     1976-04-08

EXPLICATION
Seule Marchand / Elisabeth correspond au filtre Sexe = 'F' et année 1976.
==============================================================================
FIN DU RÉSULTAT ATTENDU
==============================================================================
*/

-- Consulter la définition SQL de la vue, et non les données retournées.
SELECT OBJECT_DEFINITION(OBJECT_ID(N'dbo.Simple_vue')) AS Contenu_de_la_vue;

/*
==============================================================================
RÉSULTAT ATTENDU : DÉFINITION DE SIMPLE_VUE
==============================================================================
Le résultat est le texte SQL de la définition ALTER VIEW dbo.Simple_vue,
avec YEAR(Date_de_naissance) = 1976 et Sexe = 'F'.
Il ne s'agit pas des lignes de la table Contact.
La présentation exacte du texte dépend de sa mise en forme enregistrée.
Un résultat NULL peut indiquer un objet introuvable ou des droits insuffisants.
==============================================================================
FIN DU RÉSULTAT ATTENDU
==============================================================================
*/

----------------------------------------------------------------------------------
-- 2. RENOMMER UNE VUE
----------------------------------------------------------------------------------

/*
LANGAGE NATUREL
Je veux renommer dbo.Simple_vue en dbo.simple_vue02.

DESCRIPTION
sp_rename est une procédure stockée système qui renomme un objet.
Le renommage ne modifie pas les données retournées par la vue.
ATTENTION : le texte de définition peut conserver l'ancien nom.
Les requêtes et objets dépendants ne sont pas mis à jour automatiquement.
Pour une application réelle, Microsoft recommande plutôt de supprimer
et recréer la vue avec son nouveau nom après examen des dépendances et droits.
*/

EXEC sp_rename
     'dbo.Simple_vue',
     'simple_vue02',
     'OBJECT';
GO

-- Consulter la vue sous son nouveau nom.
SELECT *
FROM dbo.simple_vue02;

/*
==============================================================================
RÉSULTAT ATTENDU : SIMPLE_VUE02 (1 LIGNE)
==============================================================================
Total  Sexe  Date_de_naissance
1      F     1976-04-08

EXPLICATION
Le nom de la vue change, mais le résultat reste identique.
==============================================================================
FIN DU RÉSULTAT ATTENDU
==============================================================================
*/

----------------------------------------------------------------------------------
-- 3. AFFICHER LES VUES EXISTANTES
----------------------------------------------------------------------------------

-- Afficher le schéma et le nom des vues visibles dans BDD.
SELECT TABLE_SCHEMA,
       TABLE_NAME
FROM INFORMATION_SCHEMA.VIEWS;

/*
==============================================================================
RÉSULTAT ATTENDU : SCHÉMA ET NOM DES VUES
==============================================================================
TABLE_SCHEMA  TABLE_NAME
dbo           simple_vue02
dbo           Vue_Sebastien
dbo           Vue_Bruno

Ces trois vues sont attendues si la vidéo 174 a été exécutée intégralement.
D'autres vues peuvent apparaître selon BDD et les autorisations.
==============================================================================
FIN DU RÉSULTAT ATTENDU
==============================================================================
*/

-- Afficher uniquement le nom des vues visibles.
SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.VIEWS;

/*
==============================================================================
RÉSULTAT ATTENDU : NOMS DES VUES
==============================================================================
TABLE_NAME
simple_vue02
Vue_Sebastien
Vue_Bruno

D'autres noms peuvent apparaître dans la base de données.
==============================================================================
FIN DU RÉSULTAT ATTENDU
==============================================================================
*/

----------------------------------------------------------------------------------
-- 4. SUPPRIMER UNE VUE
----------------------------------------------------------------------------------

/*
LANGAGE NATUREL
Je veux supprimer dbo.simple_vue02, puis vérifier qu'elle n'existe plus.

DESCRIPTION
DROP VIEW supprime la vue, sans supprimer dbo.Contact ni ses données.
*/

DROP VIEW dbo.simple_vue02;
GO

-- Vérifier les vues restantes.
SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.VIEWS;

/*
==============================================================================
RÉSULTAT ATTENDU : APRÈS SUPPRESSION
==============================================================================
TABLE_NAME
Vue_Sebastien
Vue_Bruno

simple_vue02 ne figure plus dans la liste.
D'autres vues peuvent toujours apparaître.
La table dbo.Contact et ses 18 enregistrements ne sont pas supprimés.
==============================================================================
FIN DU RÉSULTAT ATTENDU
==============================================================================
*/

----------------------------------------------------------------------------------
-- CONCLUSION : GESTION DES VUES
----------------------------------------------------------------------------------

/*
- ALTER VIEW : modifie la définition d'une vue existante.
- sp_rename : procédure stockée système qui renomme un objet.
- INFORMATION_SCHEMA.VIEWS : liste les vues visibles dans la base.
- TABLE_SCHEMA : indique le schéma de la vue.
- TABLE_NAME : indique le nom de la vue.
- OBJECT_DEFINITION : retourne le texte SQL de la définition, si accessible.
- DROP VIEW : supprime la vue sans supprimer les données des tables sources.
- GO : sépare les lots dans SSMS; ce n'est pas une instruction T-SQL.

BILAN
Nous avons modifié, consulté, renommé, listé et supprimé une vue.
Les résultats attendus ont été calculés à partir des données fournies,
mais n'ont pas été exécutés sur le serveur SQL Server de l'utilisateur.
*/

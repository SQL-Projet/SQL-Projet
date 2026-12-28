
/**************************************************************************************
**************** LE SELECT ET LE WHERE (SECTION 3) (VIDÉO 12) ************************
//select_where
**************************************************************************************/

/*
LANGAGE NATUREL

Je veux apprendre à consulter les données de la table Table1
créée et remplie pendant la vidéo 11.

Cette table contient sept contacts :

Tremblay Jean
Gagnon Michel
Bouchard Lucie
Morin Paul
Lavoie Julie
Pelletier Alain
Caron Sophie

Je veux apprendre à :

- Afficher toutes les colonnes.
- Afficher une seule colonne.
- Choisir plusieurs colonnes.
- Modifier l'ordre d'affichage des colonnes.
- Filtrer les données avec WHERE.

NOTE :
Les résultats supposent que les exercices de la vidéo 11
ont été exécutés une seule fois, dans l'ordre.
*/

USE BDD01;
GO


/**************************************************************************************
SECTION SELECT 
**************************************************************************************/


----------------------------------------------------------------------------------
-- 1. AFFICHER TOUTES LES COLONNES
----------------------------------------------------------------------------------

/*
LANGAGE NATUREL

Je veux afficher toutes les lignes de Table1
avec toutes les colonnes.

DESCRIPTION

- SELECT permet de consulter les données.
- * signifie toutes les colonnes.
- FROM indique la table utilisée.
*/

SELECT *
FROM dbo.Table1;


/*
==============================================================================
RÉSULTAT ATTENDU : SELECT *
==============================================================================

Nom          Prenom
-----------  -----------
Tremblay     Jean
Gagnon       Michel
Bouchard     Lucie
Morin        Paul
Lavoie       Julie
Pelletier    Alain
Caron        Sophie

Nombre de lignes : 7

EXPLICATION :

La requête affiche toutes les lignes et les deux colonnes
de la table Table1.

==============================================================================
FIN DU RÉSULTAT ATTENDU
==============================================================================
*/


----------------------------------------------------------------------------------
-- 2. AFFICHER UNIQUEMENT LA COLONNE NOM
----------------------------------------------------------------------------------

/*
LANGAGE NATUREL

Je veux afficher toutes les lignes de Table1,
mais uniquement la colonne Nom.

DESCRIPTION

SELECT Nom sélectionne une seule colonne.

Les autres colonnes ne sont pas affichées.
*/

SELECT Nom
FROM dbo.Table1;


/*
==============================================================================
RÉSULTAT ATTENDU : COLONNE NOM
==============================================================================

Nom
-----------
Tremblay
Gagnon
Bouchard
Morin
Lavoie
Pelletier
Caron

Nombre de lignes : 7

EXPLICATION :

La requête affiche uniquement les noms de famille.

Les prénoms ne sont pas affichés.

==============================================================================
FIN DU RÉSULTAT ATTENDU
==============================================================================
*/


----------------------------------------------------------------------------------
-- 3. AFFICHER LES COLONNES PRENOM ET NOM
----------------------------------------------------------------------------------

/*
LANGAGE NATUREL

Je veux afficher toutes les lignes de Table1.

Je veux voir la colonne Prenom en premier,
puis la colonne Nom.

DESCRIPTION

Les colonnes sont affichées dans l'ordre
où elles sont indiquées dans SELECT.
*/

SELECT Prenom,
       Nom
FROM dbo.Table1;


/*
==============================================================================
RÉSULTAT ATTENDU : PRENOM PUIS NOM
==============================================================================

Prenom       Nom
-----------  -----------
Jean         Tremblay
Michel       Gagnon
Lucie        Bouchard
Paul         Morin
Julie        Lavoie
Alain        Pelletier
Sophie       Caron

Nombre de lignes : 7

EXPLICATION :

La colonne Prenom apparaît avant la colonne Nom.

L'ordre des colonnes est déterminé par SELECT.

==============================================================================
FIN DU RÉSULTAT ATTENDU
==============================================================================
*/


----------------------------------------------------------------------------------
-- 4. AFFICHER LES COLONNES NOM ET PRENOM
----------------------------------------------------------------------------------

/*
LANGAGE NATUREL

Je veux afficher toutes les lignes de Table1.

Cette fois, je veux afficher Nom en premier,
puis Prenom.

DESCRIPTION

Changer l'ordre des colonnes dans SELECT
change leur ordre d'affichage dans le résultat.

Cela ne modifie pas la structure de la table.
*/

SELECT Nom,
       Prenom
FROM dbo.Table1;


/*
==============================================================================
RÉSULTAT ATTENDU : NOM PUIS PRENOM
==============================================================================

Nom          Prenom
-----------  -----------
Tremblay     Jean
Gagnon       Michel
Bouchard     Lucie
Morin        Paul
Lavoie       Julie
Pelletier    Alain
Caron        Sophie

Nombre de lignes : 7

EXPLICATION :

La colonne Nom apparaît avant Prenom.

Les données restent identiques.

Seul l'ordre d'affichage des colonnes change.

==============================================================================
FIN DU RÉSULTAT ATTENDU
==============================================================================
*/


/**************************************************************************************
SECTION WHERE 
**************************************************************************************/


----------------------------------------------------------------------------------
-- 5. RECHERCHER UN CONTACT PAR SON NOM
----------------------------------------------------------------------------------

/*
LANGAGE NATUREL

Je veux afficher le prénom et le nom
de toutes les personnes dont le nom est Tremblay.

DESCRIPTION

- WHERE permet de filtrer les lignes.

- Nom = 'Tremblay' conserve uniquement les contacts
  dont le nom correspond à Tremblay.
*/

SELECT Prenom,
       Nom
FROM dbo.Table1
WHERE Nom = 'Tremblay';


/*
==============================================================================
RÉSULTAT ATTENDU : NOM = TREMBLAY
==============================================================================

Prenom       Nom
-----------  -----------
Jean         Tremblay

Nombre de lignes : 1

EXPLICATION :

La requête retourne uniquement Jean Tremblay.

Les autres contacts sont exclus par WHERE.

==============================================================================
FIN DU RÉSULTAT ATTENDU
==============================================================================
*/


----------------------------------------------------------------------------------
-- 6. RECHERCHER UN AUTRE CONTACT PAR SON NOM
----------------------------------------------------------------------------------

/*
LANGAGE NATUREL

Je veux afficher le prénom et le nom
de toutes les personnes dont le nom est Gagnon.

DESCRIPTION

WHERE Nom = 'Gagnon' conserve uniquement
les lignes dont la colonne Nom contient Gagnon.
*/

SELECT Prenom,
       Nom
FROM dbo.Table1
WHERE Nom = 'Gagnon';


/*
==============================================================================
RÉSULTAT ATTENDU : NOM = GAGNON
==============================================================================

Prenom       Nom
-----------  -----------
Michel       Gagnon

Nombre de lignes : 1

EXPLICATION :

La requête retourne uniquement Michel Gagnon.

==============================================================================
FIN DU RÉSULTAT ATTENDU
==============================================================================
*/


----------------------------------------------------------------------------------
-- 7. RECHERCHER UN NOM DANS LA MAUVAISE COLONNE
----------------------------------------------------------------------------------

/*
LANGAGE NATUREL

Je veux rechercher Gagnon, mais cette fois
dans la colonne Prenom plutôt que dans Nom.

Je veux comprendre pourquoi aucune ligne
n'est retournée.

DESCRIPTION

WHERE Prenom = 'Gagnon' cherche Gagnon
dans la colonne des prénoms.

Or, Gagnon est un nom de famille dans notre table.
*/

SELECT Prenom,
       Nom
FROM dbo.Table1
WHERE Prenom = 'Gagnon';


/*
==============================================================================
RÉSULTAT ATTENDU : PRENOM = GAGNON
==============================================================================

Prenom       Nom
-----------  -----------
(Aucune ligne retournée)

Nombre de lignes : 0

EXPLICATION :

La requête est correcte sur le plan SQL.

Cependant, aucun contact ne possède
le prénom Gagnon dans notre table.

Gagnon se trouve dans la colonne Nom.

C'est pourquoi SQL Server ne retourne aucune ligne.

==============================================================================
FIN DU RÉSULTAT ATTENDU
==============================================================================
*/


----------------------------------------------------------------------------------
-- CONCLUSION : SELECT ET WHERE
----------------------------------------------------------------------------------

/*
SELECT :

- Permet de choisir les colonnes à afficher.

- SELECT * affiche toutes les colonnes.

- SELECT Nom affiche uniquement la colonne Nom.

- L'ordre des colonnes dans SELECT détermine
  leur ordre d'affichage dans le résultat.


FROM :

- Indique la table dans laquelle les données
  doivent être recherchées.


WHERE :

- Permet de filtrer les lignes selon une condition.

- L'opérateur = recherche une valeur égale
  à celle indiquée.

- Si aucune ligne ne correspond à la condition,
  le résultat est vide.

- Un résultat vide ne signifie pas nécessairement
  que la requête contient une erreur.


IMPORTANT :

Sans ORDER BY, SQL Server ne garantit pas
l'ordre des lignes retournées.


BILAN :

Nous avons utilisé SELECT pour choisir les colonnes.

Nous avons utilisé FROM pour indiquer la table.

Nous avons utilisé WHERE pour sélectionner
uniquement les contacts répondant à une condition.

Nous avons également constaté qu'une requête
correcte peut retourner zéro ligne.
*/


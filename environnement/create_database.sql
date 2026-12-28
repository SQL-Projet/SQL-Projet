/**************************************************************************************
*************** CREER UNE BASE DE DONNEES (SECTION 2) (VIDEO 7) ***********************
**************************************************************************************/
/*
LANGAGE NATUREL
Je veux verifier si BDD01 existe. Si oui, afficher un message.
Sinon, creer BDD01 et verifier sa presence.

PRECAUTION
Executer dans une instance SQL Server d'exercice, depuis la base master.
Les resultats ci-dessous sont des scenarios attendus, pas des resultats
observes sur ton serveur. Les autorisations necessaires sont supposees.
*/
USE master;
GO

----------------------------------------------------------------------------------
-- 1. CREER BDD01 SI ELLE N'EXISTE PAS
----------------------------------------------------------------------------------
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'BDD01')
BEGIN
    PRINT 'La base de donnees BDD01 existe deja.';
END
ELSE
BEGIN
    PRINT 'BDD01 n''existe pas. Creation en cours.';
    CREATE DATABASE BDD01;
    PRINT 'Commande de creation de BDD01 terminee.';
END;
GO

/*
==============================================================================
RESULTAT ATTENDU : ONGLET MESSAGES
==============================================================================
SCENARIO A : BDD01 n'existait pas et la creation reussit.
BDD01 n'existe pas. Creation en cours.
Commande de creation de BDD01 terminee.

SCENARIO B : BDD01 existait deja.
La base de donnees BDD01 existe deja.

EXPLICATION
IF EXISTS determine quel bloc BEGIN / END sera execute.
==============================================================================
FIN DU RESULTAT ATTENDU
==============================================================================
*/

-- Verifier que BDD01 est maintenant presente.
SELECT name
FROM sys.databases
WHERE name = 'BDD01';

/*
==============================================================================
RESULTAT ATTENDU : VERIFICATION DE BDD01
==============================================================================
name
-----
BDD01

Une ligne si la base existe et est visible pour l'utilisateur.
==============================================================================
FIN DU RESULTAT ATTENDU
==============================================================================
*/

/**************************************************************************************
********** RENOMMER ET SUPPRIMER UNE BASE (SECTION 2) (VIDEO 8) **********************
**************************************************************************************/
/*
LANGAGE NATUREL
Je veux renommer BDD01 en BDD02, puis supprimer BDD02.

ATTENTION
Ces commandes modifient reellement les bases de donnees.
SINGLE_USER WITH ROLLBACK IMMEDIATE peut deconnecter d'autres sessions
et annuler leurs transactions en cours. DROP DATABASE est destructif.
Executer les etapes dans l'ordre, uniquement dans un environnement de test.
*/
USE master;
GO

----------------------------------------------------------------------------------
-- 2. RENOMMER BDD01 EN BDD02
----------------------------------------------------------------------------------
/*
DESCRIPTION
- Verifier que BDD01 existe et que BDD02 n'existe pas.
- SINGLE_USER reserve l'acces a une seule connexion.
- MODIFY NAME change le nom de la base.
- MULTI_USER retablit l'acces normal.
*/
IF DB_ID('BDD01') IS NULL
BEGIN
    PRINT 'BDD01 est introuvable : renommage impossible.';
END
ELSE IF DB_ID('BDD02') IS NOT NULL
BEGIN
    PRINT 'BDD02 existe deja : renommage impossible.';
END
ELSE
BEGIN
    PRINT 'BDD02 est disponible. Renommage en cours.';
    ALTER DATABASE BDD01 SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    ALTER DATABASE BDD01 MODIFY NAME = BDD02;
    ALTER DATABASE BDD02 SET MULTI_USER;
    PRINT 'Renommage de BDD01 en BDD02 termine.';
END;
GO

/*
==============================================================================
RESULTAT ATTENDU : ONGLET MESSAGES
==============================================================================
SCENARIO A : BDD01 existe, BDD02 est libre et tout reussit.
BDD02 est disponible. Renommage en cours.
Renommage de BDD01 en BDD02 termine.

SCENARIO B : BDD01 est absente.
BDD01 est introuvable : renommage impossible.

SCENARIO C : BDD02 existe deja.
BDD02 existe deja : renommage impossible.

Une erreur d'autorisation ou d'acces exclusif peut aussi interrompre
le renommage. Dans ce cas, ne pas supposer qu'il est termine.
==============================================================================
FIN DU RESULTAT ATTENDU
==============================================================================
*/

-- Verifier les noms apres le renommage.
SELECT name, user_access_desc
FROM sys.databases
WHERE name IN ('BDD01', 'BDD02');

/*
==============================================================================
RESULTAT ATTENDU : APRES RENOMMAGE REUSSI
==============================================================================
name    user_access_desc
------  ----------------
BDD02   MULTI_USER

BDD01 ne figure plus dans le resultat.
Si le renommage n'a pas eu lieu, le resultat sera different.
==============================================================================
FIN DU RESULTAT ATTENDU
==============================================================================
*/

----------------------------------------------------------------------------------
-- 3. SUPPRIMER BDD02
----------------------------------------------------------------------------------
/*
LANGAGE NATUREL
Je veux supprimer BDD02 si elle existe, puis verifier sa disparition.

ATTENTION : SUPPRESSION DEFINITIVE DE LA BASE D'EXERCICE.
La commande suivante est volontairement active, comme dans ton exercice.
Ne l'executer qu'apres avoir verifie le nom et les donnees a conserver.
*/
IF DB_ID('BDD02') IS NOT NULL
BEGIN
    PRINT 'BDD02 existe. Suppression en cours.';
    ALTER DATABASE BDD02 SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE BDD02;
    PRINT 'BDD02 a ete supprimee.';
END
ELSE
BEGIN
    PRINT 'BDD02 n''existe pas. Aucune suppression necessaire.';
END;
GO

/*
==============================================================================
RESULTAT ATTENDU : ONGLET MESSAGES
==============================================================================
SCENARIO A : BDD02 existe et la suppression reussit.
BDD02 existe. Suppression en cours.
BDD02 a ete supprimee.

SCENARIO B : BDD02 est absente.
BDD02 n'existe pas. Aucune suppression necessaire.

En cas d'erreur, verifier l'etat de la base avant de recommencer.
==============================================================================
FIN DU RESULTAT ATTENDU
==============================================================================
*/

-- Verifier que BDD02 n'existe plus.
SELECT name
FROM sys.databases
WHERE name = 'BDD02';

/*
==============================================================================
RESULTAT ATTENDU : VERIFICATION FINALE
==============================================================================
name
-----
(Aucune ligne retournee)

EXPLICATION
Si la suppression a reussi, la recherche ne retourne aucune ligne.
==============================================================================
FIN DU RESULTAT ATTENDU
==============================================================================
*/

USE master;
GO

----------------------------------------------------------------------------------
-- 5. RECREER BDD01 SI ELLE N'EXISTE PAS POUR LE RESTE DES EXERCISES
----------------------------------------------------------------------------------
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'BDD01')
BEGIN
    PRINT 'La base de donnees BDD01 existe deja.';
END
ELSE
BEGIN
    PRINT 'BDD01 n''existe pas. Creation en cours.';
    CREATE DATABASE BDD01;
    PRINT 'Commande de creation de BDD01 terminee.';
END;
GO



----------------------------------------------------------------------------------
-- CONCLUSION : GESTION DES BASES DE DONNEES
----------------------------------------------------------------------------------
/*
- IF EXISTS / DB_ID : verifier l'existence d'une base.
- CREATE DATABASE : creer une base.
- ALTER DATABASE ... MODIFY NAME : renommer une base.
- SINGLE_USER : limiter temporairement l'acces a une connexion.
- MULTI_USER : retablir l'acces multi-utilisateur.
- DROP DATABASE : supprimer une base et ses donnees.
- PRINT : afficher un message dans SSMS.
- sys.databases : verifier les bases visibles et leur etat.

BILAN ATTENDU SI TOUT REUSSIT
1. BDD01 est creee.
2. BDD01 devient BDD02.
3. BDD02 est supprimee.
4. Aucune des deux bases d'exercice ne reste presente.
5. Recréer DB001 pour le reste des exercises

Ne jamais appliquer cet exercice tel quel a une base de production.
*/

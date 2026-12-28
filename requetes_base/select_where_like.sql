
/**************************************************************************************
*********** RENOMMER LES COLONNES AVEC LES ALIAS (SECTION 6) (VIDÉO 29) **************
**************************************************************************************/

/*
LANGAGE NATUREL

Je veux créer une table appelée Contact dans la base de données BDD.

Cette table contiendra les informations suivantes :
- Le nom de famille.
- Le prénom.
- L'âge.
- Le sexe.
- La date de naissance.

Je veux ensuite insérer 15 contacts pour pratiquer différentes
requêtes SQL dans les prochaines sections.

Certains contacts auront le même âge.

Le contact Boutin Ludivine apparaîtra deux fois afin de créer
volontairement un doublon dans la table.
*/

USE BDD;
GO

----------------------------------------------------------------------------------
-- 1. CRÉATION DE LA TABLE CONTACT
----------------------------------------------------------------------------------

/*
DESCRIPTION DE LA REQUÊTE

- CREATE TABLE permet de créer une nouvelle table.

- VARCHAR(200) permet de stocker du texte jusqu'à 200 caractères.

- INT permet de stocker un nombre entier.

- CHAR(1) permet de stocker un seul caractère, comme M ou F.

- DATE permet de stocker une date sans l'heure.

- GO sépare les lots d'instructions dans SSMS.

NOTE :
La table Contact ne doit pas déjà exister dans BDD.
*/

CREATE TABLE dbo.Contact
(
    nom VARCHAR(200),
    prenom VARCHAR(200),
    age INT,
    sexe CHAR(1),
    date_de_naissance DATE
);
GO

----------------------------------------------------------------------------------
-- 2. VÉRIFIER LA CRÉATION DE LA TABLE
----------------------------------------------------------------------------------

-- Afficher les noms des tables accessibles dans la base de données.

SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';

/*
==============================================================================
RÉSULTAT ATTENDU : VÉRIFICATION DE LA TABLE
==============================================================================

TABLE_NAME
--------------------
Contact

EXPLICATION :

La table Contact apparaît dans la liste des tables
de la base de données BDD.

D'autres tables peuvent également apparaître si elles existent dans BDD
et sont visibles par l'utilisateur.

==============================================================================
FIN DU RÉSULTAT ATTENDU
==============================================================================
*/

----------------------------------------------------------------------------------
-- 3. INSÉRER LES CONTACTS DANS LA TABLE
----------------------------------------------------------------------------------

/*
LANGAGE NATUREL

Je veux insérer 15 contacts québécois dans la table Contact.

Je conserve les noms Fournillet, Faurnillet, Thuillier et Chuillier
pour les exercices sur l'opérateur LIKE de la vidéo 30.

Je conserve également un doublon volontaire pour Boutin Ludivine.

DESCRIPTION DE LA REQUÊTE

- INSERT INTO permet d'ajouter des lignes dans une table.

- VALUES contient les valeurs à insérer.

- Chaque groupe entre parenthèses représente un contact.

- Les colonnes sont indiquées explicitement pour éviter
  de dépendre de leur ordre dans la table.

- Les dates utilisent le format AAAA-MM-JJ.
*/

INSERT INTO dbo.Contact
    (nom, prenom, age, sexe, date_de_naissance)
VALUES
    ('Marchand',   'Elisabeth', 18, 'F', '1976-04-08'),
    ('Tremblay',   'Melanie',   16, 'F', '1978-04-08'),
    ('Gagnon',     'Sandrine',  17, 'F', '1987-02-05'),
    ('Morin',      'Bruno',     23, 'M', '1970-06-05'),
    ('Lavoie',     'Michel',    22, 'M', '1983-02-08'),
    ('Bouchard',   'Pascal',    22, 'M', '1983-02-08'),
    ('Lavoie',     'Micheline', 37, 'F', '1975-02-08'),
    ('Fournillet', 'Alain',     22, 'M', '1983-01-01'),
    ('Faurnillet', 'Pascal',    48, 'M', '1960-06-12'),
    ('Boutin',     'Ludivine',  47, 'F', '1965-01-22'),
    ('Lefebvre',   'Valerie',   28, 'F', '1978-09-24'),
    ('Thuillier',  'olivier',   41, 'M', '1976-12-08'),
    ('Chuillier',  'olivier',   41, 'M', '1976-12-08'),
    ('Pelletier',  'Amelie',    34, 'F', '1983-08-05'),
    ('Boutin',     'Ludivine',  47, 'F', '1965-01-22');
GO

/*
==============================================================================
RÉSULTAT ATTENDU : INSERT INTO
==============================================================================

(15 rows affected)

EXPLICATION :

Les 15 contacts ont été ajoutés dans la table Contact.

Deux lignes identiques correspondent au contact Boutin Ludivine.

==============================================================================
FIN DU RÉSULTAT ATTENDU
==============================================================================
*/

----------------------------------------------------------------------------------
-- 4. CONSULTER LES DONNÉES DE LA TABLE
----------------------------------------------------------------------------------

/*
LANGAGE NATUREL

Je veux afficher toutes les colonnes et toutes les lignes
de la table Contact pour vérifier les données insérées.

DESCRIPTION DE LA REQUÊTE

- SELECT permet de consulter les données.

- L'astérisque (*) indique que toutes les colonnes seront affichées.

- FROM indique la table dans laquelle SQL Server doit chercher les données.
*/

SELECT *
FROM dbo.Contact;

/*
==============================================================================
RÉSULTAT ATTENDU : SELECT * FROM CONTACT
==============================================================================

nom          prenom      age  sexe  date_de_naissance
------------ ----------- ---- ----- -----------------
Marchand     Elisabeth   18   F     1976-04-08
Tremblay     Melanie     16   F     1978-04-08
Gagnon       Sandrine    17   F     1987-02-05
Morin        Bruno       23   M     1970-06-05
Lavoie       Michel      22   M     1983-02-08
Bouchard     Pascal      22   M     1983-02-08
Lavoie       Micheline   37   F     1975-02-08
Fournillet   Alain       22   M     1983-01-01
Faurnillet   Pascal      48   M     1960-06-12
Boutin       Ludivine    47   F     1965-01-22
Lefebvre     Valerie     28   F     1978-09-24
Thuillier    olivier     41   M     1976-12-08
Chuillier    olivier     41   M     1976-12-08
Pelletier    Amelie      34   F     1983-08-05
Boutin       Ludivine    47   F     1965-01-22

Nombre de lignes : 15

EXPLICATION :

La requête affiche les cinq colonnes de la table Contact.

Les deux lignes Boutin Ludivine sont conservées,
car SELECT * ne supprime pas les doublons.

Sans ORDER BY, l'ordre des lignes n'est pas garanti.

==============================================================================
FIN DU RÉSULTAT ATTENDU
==============================================================================
*/

----------------------------------------------------------------------------------
-- 5. RENOMMER UNE COLONNE AVEC UN ALIAS
----------------------------------------------------------------------------------

/*
LANGAGE NATUREL

Je veux afficher uniquement la colonne nom de la table Contact.

Cependant, dans le résultat, je veux que cette colonne
porte le nom surnom.

DESCRIPTION DE LA REQUÊTE

- SELECT nom sélectionne uniquement la colonne nom.

- AS surnom donne un nom temporaire à la colonne affichée.

- FROM Contact indique la table utilisée.

IMPORTANT :

L'alias ne modifie pas le véritable nom de la colonne
dans la structure de la table.
*/

SELECT nom AS surnom
FROM dbo.Contact;

/*
==============================================================================
RÉSULTAT ATTENDU : UTILISATION D'UN ALIAS
==============================================================================

surnom
------------
Marchand
Tremblay
Gagnon
Morin
Lavoie
Bouchard
Lavoie
Fournillet
Faurnillet
Boutin
Lefebvre
Thuillier
Chuillier
Pelletier
Boutin

Nombre de lignes : 15

EXPLICATION :

La requête affiche uniquement les noms de famille.

Le titre de la colonne est maintenant surnom.

Le nom réel de la colonne dans la table reste nom.

Les doublons sont conservés.

==============================================================================
FIN DU RÉSULTAT ATTENDU
==============================================================================
*/

----------------------------------------------------------------------------------
-- CONCLUSION : RENOMMER LES COLONNES AVEC LES ALIAS
----------------------------------------------------------------------------------

/*
- CREATE TABLE permet de créer une nouvelle table.

- INSERT INTO permet d'ajouter des enregistrements.

- SELECT permet de consulter les données.

- SELECT * affiche toutes les colonnes.

- AS permet de donner un nom temporaire à une colonne dans le résultat.

- Un alias ne modifie pas la structure de la table.

- SELECT * conserve les lignes en double.

- Sans ORDER BY, SQL Server ne garantit pas l'ordre des lignes retournées.

BILAN :

Nous avons créé une table Contact, inséré 15 contacts,
consulté les données et utilisé un alias pour modifier
le nom affiché d'une colonne.

La table est maintenant prête pour les exercices
sur l'opérateur LIKE de la vidéo 30.

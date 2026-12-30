/**************************************************************************************
*********** OPERATEUR LIKE (SECTION 6) (VIDEO 30) ***********************************
**************************************************************************************/
/*
LANGAGE NATUREL
Je veux pratiquer les recherches de motifs avec LIKE dans dbo.Contact.
Cette table contient les 15 lignes de la video 29, dont le doublon Boutin/Ludivine.
Les resultats suppposent une collation insensible a la casse.
Sans ORDER BY, l ordre d affichage n est pas garanti.
Les exemples ne modifient aucune donnee.
*/
USE BDD;
GO

----------------------------------------------------------------------------------
-- EXERCICE 1 : Nom contenant la lettre u
----------------------------------------------------------------------------------
/*
LANGAGE NATUREL
Nom contenant la lettre u.

DESCRIPTION
Le joker % accepte des caracteres avant et apres u.
*/
SELECT *
FROM dbo.Contact
WHERE nom LIKE '%u%';

/*
==============================================================================
RESULTAT ATTENDU : 7 LIGNE(S)
==============================================================================
nom          prenom      age sexe date_de_naissance
Bouchard     Pascal      22  M    1983-02-08
Fournillet   Alain       22  M    1983-01-01
Faurnillet   Pascal      48  M    1960-06-12
Boutin       Ludivine    47  F    1965-01-22
Thuillier    olivier     41  M    1976-12-08
Chuillier    olivier     41  M    1976-12-08
Boutin       Ludivine    47  F    1965-01-22

EXPLICATION
Le joker % accepte des caracteres avant et apres u.
==============================================================================
FIN DU RESULTAT ATTENDU
==============================================================================
*/

----------------------------------------------------------------------------------
-- EXERCICE 2 : Nom exactement Marchand avec =
----------------------------------------------------------------------------------
/*
LANGAGE NATUREL
Nom exactement Marchand avec =.

DESCRIPTION
Egalite du nom, en supposant une collation insensible a la casse.
*/
SELECT *
FROM dbo.Contact
WHERE nom = 'marchand';

/*
==============================================================================
RESULTAT ATTENDU : 1 LIGNE(S)
==============================================================================
nom          prenom      age sexe date_de_naissance
Marchand     Elisabeth   18  F    1976-04-08

EXPLICATION
Egalite du nom, en supposant une collation insensible a la casse.
==============================================================================
FIN DU RESULTAT ATTENDU
==============================================================================
*/

----------------------------------------------------------------------------------
-- EXERCICE 3 : Nom exactement Marchand avec LIKE
----------------------------------------------------------------------------------
/*
LANGAGE NATUREL
Nom exactement Marchand avec LIKE.

DESCRIPTION
Sans joker, LIKE recherche le nom complet.
*/
SELECT *
FROM dbo.Contact
WHERE nom LIKE 'marchand';

/*
==============================================================================
RESULTAT ATTENDU : 1 LIGNE(S)
==============================================================================
nom          prenom      age sexe date_de_naissance
Marchand     Elisabeth   18  F    1976-04-08

EXPLICATION
Sans joker, LIKE recherche le nom complet.
==============================================================================
FIN DU RESULTAT ATTENDU
==============================================================================
*/

----------------------------------------------------------------------------------
-- EXERCICE 4 : Age commencant par 2
----------------------------------------------------------------------------------
/*
LANGAGE NATUREL
Age commencant par 2.

DESCRIPTION
L age est converti en texte pour chercher le premier chiffre.
*/
SELECT *
FROM dbo.Contact
WHERE CONVERT(VARCHAR(10), age) LIKE '2%';

/*
==============================================================================
RESULTAT ATTENDU : 5 LIGNE(S)
==============================================================================
nom          prenom      age sexe date_de_naissance
Morin        Bruno       23  M    1970-06-05
Lavoie       Michel      22  M    1983-02-08
Bouchard     Pascal      22  M    1983-02-08
Fournillet   Alain       22  M    1983-01-01
Lefebvre     Valerie     28  F    1978-09-24

EXPLICATION
L age est converti en texte pour chercher le premier chiffre.
==============================================================================
FIN DU RESULTAT ATTENDU
==============================================================================
*/

----------------------------------------------------------------------------------
-- EXERCICE 5 : Age exactement egal a 2
----------------------------------------------------------------------------------
/*
LANGAGE NATUREL
Age exactement egal a 2.

DESCRIPTION
Pour un entier exact, = est preferable a LIKE.
*/
SELECT *
FROM dbo.Contact
WHERE age = 2;

/*
==============================================================================
RESULTAT ATTENDU : 0 LIGNE(S)
==============================================================================
nom          prenom      age sexe date_de_naissance
(Aucune ligne retournee)

EXPLICATION
Pour un entier exact, = est preferable a LIKE.
==============================================================================
FIN DU RESULTAT ATTENDU
==============================================================================
*/

----------------------------------------------------------------------------------
-- EXERCICE 6 : Age se terminant par 2
----------------------------------------------------------------------------------
/*
LANGAGE NATUREL
Age se terminant par 2.

DESCRIPTION
La representation textuelle de l age se termine par 2.
*/
SELECT *
FROM dbo.Contact
WHERE CONVERT(VARCHAR(10), age) LIKE '%2';

/*
==============================================================================
RESULTAT ATTENDU : 3 LIGNE(S)
==============================================================================
nom          prenom      age sexe date_de_naissance
Lavoie       Michel      22  M    1983-02-08
Bouchard     Pascal      22  M    1983-02-08
Fournillet   Alain       22  M    1983-01-01

EXPLICATION
La representation textuelle de l age se termine par 2.
==============================================================================
FIN DU RESULTAT ATTENDU
==============================================================================
*/

----------------------------------------------------------------------------------
-- EXERCICE 7 : Nom contenant la lettre v
----------------------------------------------------------------------------------
/*
LANGAGE NATUREL
Nom contenant la lettre v.

DESCRIPTION
La lettre v peut se trouver a toute position.
*/
SELECT *
FROM dbo.Contact
WHERE nom LIKE '%v%';

/*
==============================================================================
RESULTAT ATTENDU : 3 LIGNE(S)
==============================================================================
nom          prenom      age sexe date_de_naissance
Lavoie       Michel      22  M    1983-02-08
Lavoie       Micheline   37  F    1975-02-08
Lefebvre     Valerie     28  F    1978-09-24

EXPLICATION
La lettre v peut se trouver a toute position.
==============================================================================
FIN DU RESULTAT ATTENDU
==============================================================================
*/

----------------------------------------------------------------------------------
-- EXERCICE 8 : Prenom contenant la lettre n
----------------------------------------------------------------------------------
/*
LANGAGE NATUREL
Prenom contenant la lettre n.

DESCRIPTION
La comparaison suppose une collation insensible a la casse.
*/
SELECT *
FROM dbo.Contact
WHERE prenom LIKE '%N%';

/*
==============================================================================
RESULTAT ATTENDU : 7 LIGNE(S)
==============================================================================
nom          prenom      age sexe date_de_naissance
Tremblay     Melanie     16  F    1978-04-08
Gagnon       Sandrine    17  F    1987-02-05
Morin        Bruno       23  M    1970-06-05
Lavoie       Micheline   37  F    1975-02-08
Fournillet   Alain       22  M    1983-01-01
Boutin       Ludivine    47  F    1965-01-22
Boutin       Ludivine    47  F    1965-01-22

EXPLICATION
La comparaison suppose une collation insensible a la casse.
==============================================================================
FIN DU RESULTAT ATTENDU
==============================================================================
*/

----------------------------------------------------------------------------------
-- EXERCICE 9 : Date de naissance contenant 08
----------------------------------------------------------------------------------
/*
LANGAGE NATUREL
Date de naissance contenant 08.

DESCRIPTION
La date est convertie au format AAAA-MM-JJ avant la recherche.
*/
SELECT *
FROM dbo.Contact
WHERE CONVERT(CHAR(10), date_de_naissance, 23) LIKE '%08%';

/*
==============================================================================
RESULTAT ATTENDU : 8 LIGNE(S)
==============================================================================
nom          prenom      age sexe date_de_naissance
Marchand     Elisabeth   18  F    1976-04-08
Tremblay     Melanie     16  F    1978-04-08
Lavoie       Michel      22  M    1983-02-08
Bouchard     Pascal      22  M    1983-02-08
Lavoie       Micheline   37  F    1975-02-08
Thuillier    olivier     41  M    1976-12-08
Chuillier    olivier     41  M    1976-12-08
Pelletier    Amelie      34  F    1983-08-05

EXPLICATION
La date est convertie au format AAAA-MM-JJ avant la recherche.
==============================================================================
FIN DU RESULTAT ATTENDU
==============================================================================
*/

----------------------------------------------------------------------------------
-- EXERCICE 10 : Nom Fournillet ou Faurnillet
----------------------------------------------------------------------------------
/*
LANGAGE NATUREL
Nom Fournillet ou Faurnillet.

DESCRIPTION
[oa] accepte o ou a a cette position.
*/
SELECT *
FROM dbo.Contact
WHERE nom LIKE 'F[oa]urnillet';

/*
==============================================================================
RESULTAT ATTENDU : 2 LIGNE(S)
==============================================================================
nom          prenom      age sexe date_de_naissance
Fournillet   Alain       22  M    1983-01-01
Faurnillet   Pascal      48  M    1960-06-12

EXPLICATION
[oa] accepte o ou a a cette position.
==============================================================================
FIN DU RESULTAT ATTENDU
==============================================================================
*/

----------------------------------------------------------------------------------
-- EXERCICE 11 : Nom commencant par Fo ou Fa
----------------------------------------------------------------------------------
/*
LANGAGE NATUREL
Nom commencant par Fo ou Fa.

DESCRIPTION
Le motif autorise toute suite de caracteres apres Fo ou Fa.
*/
SELECT *
FROM dbo.Contact
WHERE nom LIKE 'F[oa]%';

/*
==============================================================================
RESULTAT ATTENDU : 2 LIGNE(S)
==============================================================================
nom          prenom      age sexe date_de_naissance
Fournillet   Alain       22  M    1983-01-01
Faurnillet   Pascal      48  M    1960-06-12

EXPLICATION
Le motif autorise toute suite de caracteres apres Fo ou Fa.
==============================================================================
FIN DU RESULTAT ATTENDU
==============================================================================
*/

----------------------------------------------------------------------------------
-- EXERCICE 12 : Nom Thuillier ou Chuillier
----------------------------------------------------------------------------------
/*
LANGAGE NATUREL
Nom Thuillier ou Chuillier.

DESCRIPTION
[TC] accepte T ou C au debut du nom.
*/
SELECT *
FROM dbo.Contact
WHERE nom LIKE '[TC]huillier';

/*
==============================================================================
RESULTAT ATTENDU : 2 LIGNE(S)
==============================================================================
nom          prenom      age sexe date_de_naissance
Thuillier    olivier     41  M    1976-12-08
Chuillier    olivier     41  M    1976-12-08

EXPLICATION
[TC] accepte T ou C au debut du nom.
==============================================================================
FIN DU RESULTAT ATTENDU
==============================================================================
*/

----------------------------------------------------------------------------------
-- EXERCICE 13 : Nom commencant par Th ou Ch
----------------------------------------------------------------------------------
/*
LANGAGE NATUREL
Nom commencant par Th ou Ch.

DESCRIPTION
Le motif commence par Th ou Ch.
*/
SELECT *
FROM dbo.Contact
WHERE nom LIKE '[TC]h%';

/*
==============================================================================
RESULTAT ATTENDU : 2 LIGNE(S)
==============================================================================
nom          prenom      age sexe date_de_naissance
Thuillier    olivier     41  M    1976-12-08
Chuillier    olivier     41  M    1976-12-08

EXPLICATION
Le motif commence par Th ou Ch.
==============================================================================
FIN DU RESULTAT ATTENDU
==============================================================================
*/

----------------------------------------------------------------------------------
-- EXERCICE 14 : Nom commencant par b
----------------------------------------------------------------------------------
/*
LANGAGE NATUREL
Nom commencant par b.

DESCRIPTION
Le motif cherche les noms commencant par b.
*/
SELECT *
FROM dbo.Contact
WHERE nom LIKE 'b%';

/*
==============================================================================
RESULTAT ATTENDU : 3 LIGNE(S)
==============================================================================
nom          prenom      age sexe date_de_naissance
Bouchard     Pascal      22  M    1983-02-08
Boutin       Ludivine    47  F    1965-01-22
Boutin       Ludivine    47  F    1965-01-22

EXPLICATION
Le motif cherche les noms commencant par b.
==============================================================================
FIN DU RESULTAT ATTENDU
==============================================================================
*/

----------------------------------------------------------------------------------
-- EXERCICE 15 : Nom se terminant par r
----------------------------------------------------------------------------------
/*
LANGAGE NATUREL
Nom se terminant par r.

DESCRIPTION
Le motif cherche les noms finissant par r.
*/
SELECT *
FROM dbo.Contact
WHERE nom LIKE '%r';

/*
==============================================================================
RESULTAT ATTENDU : 3 LIGNE(S)
==============================================================================
nom          prenom      age sexe date_de_naissance
Thuillier    olivier     41  M    1976-12-08
Chuillier    olivier     41  M    1976-12-08
Pelletier    Amelie      34  F    1983-08-05

EXPLICATION
Le motif cherche les noms finissant par r.
==============================================================================
FIN DU RESULTAT ATTENDU
==============================================================================
*/

----------------------------------------------------------------------------------
-- EXERCICE 16 : Rappel : nom contenant v
----------------------------------------------------------------------------------
/*
LANGAGE NATUREL
Rappel : nom contenant v.

DESCRIPTION
Repetition volontaire de l exercice 7.
*/
SELECT *
FROM dbo.Contact
WHERE nom LIKE '%v%';

/*
==============================================================================
RESULTAT ATTENDU : 3 LIGNE(S)
==============================================================================
nom          prenom      age sexe date_de_naissance
Lavoie       Michel      22  M    1983-02-08
Lavoie       Micheline   37  F    1975-02-08
Lefebvre     Valerie     28  F    1978-09-24

EXPLICATION
Repetition volontaire de l exercice 7.
==============================================================================
FIN DU RESULTAT ATTENDU
==============================================================================
*/

/*
CONCLUSION
- % represente une suite de caracteres, eventuellement vide.
- [oa] et [TC] permettent de choisir un caractere parmi plusieurs.
- Pour les entiers et les dates, CONVERT rend la recherche textuelle explicite.
- SELECT * conserve les doublons.
- Les resultats sont calcules a partir des 15 contacts fournis.
*/

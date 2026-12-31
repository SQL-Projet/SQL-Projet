# APPRENDRE SQL PAR LA PRATIQUE

### Comprendre • Écrire • Exécuter • Progresser

> On ne devient pas compétent en SQL simplement en lisant du code. C'est en écrivant ses propres requêtes, en les exécutant et en comprenant ses erreurs que l'on apprend véritablement.

## Bonjour, je suis Alain 👋

Passionné d'informatique depuis de nombreuses années, j'ai consacré plus de 30 ans de ma carrière aux infrastructures informatiques, notamment aux environnements Microsoft Exchange, aux migrations de systèmes et à l'administration de grandes infrastructures.

Aujourd'hui à la retraite, je continue à explorer les technologies par curiosité, par intérêt personnel et surtout pour le plaisir d'apprendre.

C'est dans cet esprit que j'ai entrepris ce projet consacré à Microsoft SQL Server et au langage T-SQL.

## Mon projet : Apprendre SQL par la pratique

**SQL-Projet** est un projet personnel d'apprentissage progressif de SQL Server et de T-SQL, du niveau débutant vers un niveau intermédiaire.

Mon objectif est de construire un manuel pratique, structuré et accessible, qui permet de comprendre les notions SQL et surtout de les mettre en application à l'aide d'exercices concrets.

Ce projet repose sur une conviction : **la compréhension vient de la pratique.**

Lire des explications est utile. Observer des exemples est nécessaire. Mais rien ne remplace le travail qui consiste à réfléchir à un problème, à écrire une requête, à l'exécuter et à analyser son résultat.

## Guide de démarrage : comment utiliser le manuel

Le projet est conçu pour être utilisé simplement, sans avoir à télécharger l'ensemble du dépôt GitHub.

**Le parcours :** Télécharger le manuel Word → Choisir une section → Ouvrir son lien GitHub → Consulter et copier le script → Exécuter dans SSMS → Observer et recommencer.

### Étape 1 : Télécharger le manuel principal

1. Dans le dépôt GitHub, ouvrir le dossier `document_maitre`.
2. Cliquer sur le fichier `document_maitre.doc`.
3. Cliquer sur le bouton **Download** pour télécharger le document.
4. Enregistrer le fichier sur son ordinateur.
5. Ouvrir le document avec Microsoft Word.

**Chemin du fichier :** `document_maitre/document_maitre.doc`

Il n'est pas nécessaire de télécharger une archive ZIP ni de cloner le dépôt.

### Étape 2 : Comprendre la structure du manuel

Le document Word constitue le fil conducteur de l'apprentissage.

Il est organisé en sections consacrées aux différentes notions SQL et T-SQL. Chaque section présente les explications et donne accès, au moyen de liens GitHub, aux documents contenant les exemples et les scripts associés.

Le lecteur peut avancer progressivement et revenir sur une section autant de fois qu'il le souhaite.

### Étape 3 : Accéder aux exercices pratiques

Prenons l'exemple de la clause `WHERE`, utilisée avec `SELECT`.

1. Ouvrir `document_maitre.doc` dans Microsoft Word.
2. Repérer la section consacrée à `SELECT` et `WHERE`.
3. Cliquer sur le lien GitHub indiqué dans cette section. Dans Word, il peut être nécessaire de maintenir **Ctrl** en cliquant sur le lien.
4. Le navigateur ouvre la page GitHub du document d'exercices correspondant, par exemple `select_where`.
5. Consulter les explications et repérer le script T-SQL à pratiquer.
6. Copier le script SQL depuis GitHub.
7. Ouvrir SQL Server Management Studio (SSMS) et se connecter à une instance SQL Server.
8. Ouvrir une nouvelle fenêtre de requête et sélectionner la base de données prévue pour l'exercice.
9. Coller le script, puis cliquer sur **Execute** ou appuyer sur **F5**.
10. Examiner les résultats et les comparer aux explications de l'exercice.

**Important :** les scripts doivent être exécutés dans un environnement de pratique approprié. Lire les instructions du script avant de l'exécuter, particulièrement s'il crée, modifie ou supprime des données.

### Étape 4 : Pratiquer et progresser

Pour chaque exercice :

1. Essayer de résoudre le problème par soi-même.
2. Exécuter sa requête et observer les résultats.
3. Comparer sa solution avec l'exemple proposé.
4. Modifier une condition, une valeur ou une partie de la requête.
5. Exécuter de nouveau le code et analyser les différences.
6. Recommencer jusqu'à bien comprendre la notion étudiée.

**Le but n'est pas seulement d'obtenir le bon résultat, mais de comprendre pourquoi la requête fonctionne.**

## Ma philosophie : apprendre en faisant

Je suis convaincu que la meilleure façon de développer une véritable maîtrise du SQL est de le pratiquer régulièrement.

On peut lire des dizaines de pages sur les jointures, les regroupements ou les sous-requêtes. Pourtant, tant qu'on n'a pas essayé de les construire soi-même, il est difficile de savoir si on les comprend réellement.

Ma méthode repose sur six principes :

1. Comprendre le problème exprimé en langage courant.
2. Réfléchir à la manière de le résoudre avec SQL.
3. Écrire soi-même la requête.
4. Exécuter le code dans SQL Server Management Studio.
5. Observer et expliquer les résultats obtenus.
6. Corriger et recommencer lorsque le résultat n'est pas celui attendu.

Une erreur n'est pas un échec. C'est une occasion de comprendre quelque chose qui nous échappait.

## Une méthode progressive et concrète

Le manuel propose des exercices allant des notions fondamentales vers des concepts plus avancés.

Chaque exercice peut comprendre :

- Un énoncé formulé en langage courant.
- Des tables et des données permettant de reproduire l'exemple.
- Une requête T-SQL complète et exécutable.
- Une explication étape par étape.
- Le résultat attendu, présenté séparément du code.
- Une conclusion sur les notions apprises.

L'objectif est d'encourager le lecteur à essayer d'abord par lui-même, puis à comparer sa solution avec l'exemple proposé.

## Les sujets abordés

Le projet couvre progressivement plusieurs notions de SQL Server et de T-SQL :

- Les requêtes `SELECT`, les filtres et les tris.
- Les fonctions d'agrégation et `GROUP BY`.
- Les jointures entre plusieurs tables.
- Les sous-requêtes.
- Les fonctions de fenêtrage.
- Les vues et les procédures stockées.
- Certaines notions d'administration SQL Server.

Chaque notion est abordée avec la même intention : passer de la théorie à des exercices concrets.

## Organisation du projet

Le projet repose sur deux éléments complémentaires.

### 1. Le manuel principal au format Word

Situé dans le dossier `document_maitre`, le fichier `document_maitre.doc` constitue le point de départ de l'apprentissage. Il présente les sections et les explications et contient les liens permettant d'accéder aux exercices.

### 2. Les documents et scripts hébergés sur GitHub

Les documents d'exercices et les scripts T-SQL sont organisés dans le dépôt GitHub. Les liens intégrés au manuel permettent de les consulter directement dans le navigateur et de copier le code pour l'exécuter dans SSMS.

Cette organisation permet de faire évoluer le manuel et les exercices tout en conservant une bibliothèque de scripts accessible.

## Un projet personnel et évolutif

Ce projet n'est ni une formation officielle ni un cours commercial. Il reflète mon propre parcours d'apprentissage, mes essais, mes découvertes et les connaissances que je souhaite documenter et partager.

Il continuera d'évoluer au rythme de ma progression.

Je crois profondément que les connaissances ne deviennent vraiment utiles que lorsqu'on est capable de les mettre en pratique, de les vérifier et de les expliquer.

---

# APPRENDRE SQL PAR LA PRATIQUE

### Comprendre • Écrire • Exécuter • Progresser

**Parce qu'en programmation, c'est en pratiquant qu'on apprend.**

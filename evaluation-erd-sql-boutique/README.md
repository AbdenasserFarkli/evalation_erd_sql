# Évaluation ERD et SQL — Les commandes d’une boutique

## Contexte

Une boutique de quartier utilise un cahier pour suivre ses clients, leurs cartes de fidélité et leurs commandes. La responsable veut passer à MySQL pour retrouver les cartes de fidélité, compter les commandes de chaque client et calculer le montant total des ventes. Elle doit aussi pouvoir corriger le montant d’une commande et supprimer une commande saisie par erreur.

Pour chaque commande, la boutique enregistre le client, la date et le montant total en dirhams (MAD). Un client peut commander sans carte de fidélité.

## 1. Dessiner le diagramme ERD

Représente les trois tables suivantes avec leurs colonnes, leurs types de données, leurs clés primaires et leurs clés étrangères.

| Table | Informations à stocker |
| --- | --- |
| `clients` | Identifiant, nom, prénom et adresse e-mail |
| `cartes_fidelite` | Identifiant, numéro de carte unique, date de création et client titulaire |
| `commandes` | Identifiant, date, montant total et client qui a passé la commande |

Indique les cardinalités de chaque côté des relations.

| Relation | Règle de gestion |
| --- | --- |
| Client et carte de fidélité (1:1) | Un client a zéro ou une carte. Une carte appartient à exactement un client. |
| Client et commande (1:N) | Un client peut avoir zéro, une ou plusieurs commandes. Une commande appartient à exactement un client. |

Exporte ton diagramme dans le [dossier `erd/`](erd/) sous le nom `erd.png` ou `erd.pdf`.

## 2. Créer les tables et insérer les données

Dans [`schema.sql`](schema.sql), crée la base et les tables. Ajoute les clés et les contraintes nécessaires pour appliquer les règles du diagramme. Choisis des types adaptés aux dates et aux montants décimaux.

Dans [`seed.sql`](seed.sql), utilise `INSERT INTO` pour ajouter au moins **4 clients, 3 cartes de fidélité et 6 commandes**. Prévois les cas suivants.

- Un client sans carte qui a passé au moins une commande.
- Un client sans commande, un client avec une seule commande et un client avec exactement deux commandes.
- Au moins une commande de moins de 100 MAD et une commande de 100 MAD ou plus.

## 3. Écrire les requêtes

Complète les sections numérotées dans [`query.sql`](query.sql).

| Nº | Résultat attendu | SQL à utiliser |
| --- | --- | --- |
| 1 | Le nom, le prénom et l’e-mail de tous les clients. | `SELECT` |
| 2 | La date et le montant des commandes d’au moins 100 MAD, de la plus chère à la moins chère. | `SELECT`, `WHERE`, `ORDER BY` |
| 3 | Le nom, le prénom et le numéro de carte des clients qui ont une carte de fidélité. | `INNER JOIN` |
| 4 | Le nom, le prénom et le nombre de commandes de chaque client. Affiche `0` pour les clients sans commande. | `LEFT JOIN`, `COUNT`, `GROUP BY` |
| 5 | La somme des montants de toutes les commandes. | `SUM` |
| 6 | Le montant de la commande la plus chère. | `MAX` |
| 7 | Le nom, le prénom et le nombre de commandes des clients qui ont passé au moins deux commandes. Affiche d’abord ceux qui en ont le plus. | `COUNT`, `GROUP BY`, `HAVING`, `ORDER BY` |

**8. Corriger une commande saisie par erreur**

1. Ajoute une commande de **120 MAD** pour un client existant avec `INSERT INTO`.
2. Passe le montant de cette commande à **150 MAD** avec `UPDATE`.
3. Supprime cette même commande avec `DELETE`.

Cible la commande par son identifiant dans le `WHERE` de la modification et de la suppression.

## 4. Vérifier et remettre le travail

| Emplacement | Contenu attendu |
| --- | --- |
| `erd/erd.png` ou `erd/erd.pdf` | Ton diagramme ERD exporté |
| `schema.sql` | La création de la base, des tables et des contraintes |
| `seed.sql` | Les données de test |
| `query.sql` | Les sept requêtes de lecture et l’exercice de correction |

1. Dans MySQL, exécute tes scripts sur une base vierge dans cet ordre. Lance `schema.sql`, sélectionne la base créée, puis lance `seed.sql` et `query.sql`.
2. Vérifie que la requête 4 affiche bien un client avec `0` commande et que la requête 7 inclut le client qui a passé exactement deux commandes.
3. Fais un commit, pousse ton travail sur **ton dépôt GitHub** et transmets un lien accessible au formateur.

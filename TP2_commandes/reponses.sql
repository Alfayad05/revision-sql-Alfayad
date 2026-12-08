-- TP 2 · Clients et commandes · réponses

SET SQL_SAFE_UPDATES = 0;
/*
Query OK, 0 rows affected
*/

-- 1. Obtenir l’utilisateur ayant le prénom “Muriel” et le mot de passe “test11”, sachant que l’encodage du mot de passe est effectué avec l’algorithme Sha1.
SELECT id, prenom, nom, email, ville
FROM client
WHERE prenom = 'Muriel'
  AND password = SHA1('test11');
/*
+----+--------+--------+--------------------+-------+
| id | prenom | nom    | email              | ville |
+----+--------+--------+--------------------+-------+
| 11 | Muriel | Dupuis | muriel@example.com | Paris |
+----+--------+--------+--------------------+-------+
1 row in set
*/

-- 2. Obtenir la liste de tous les produits qui sont présent sur plusieurs commandes.
SELECT nom
FROM commande_ligne
GROUP BY nom
HAVING COUNT(DISTINCT commande_id) > 1;
/*
+------------+
| nom        |
+------------+
| Produit 00 |
| Produit 07 |
| Produit 12 |
| Produit 2E |
| Produit 3C |
| Produit 52 |
| Produit 67 |
| Produit 6D |
| Produit 78 |
| Produit 8A |
| Produit 93 |
| Produit 95 |
| Produit C4 |
| Produit D6 |
| Produit D9 |
| Produit DD |
| Produit DE |
| Produit E1 |
| Produit FC |
+------------+
19 rows in set
*/

-- 3. Obtenir la liste de tous les produits qui sont présent sur plusieurs commandes et y ajouter une colonne qui liste les identifiants des commandes associées.
SELECT nom, GROUP_CONCAT(commande_id) AS commandes
FROM commande_ligne
GROUP BY nom
HAVING COUNT(DISTINCT commande_id) > 1;
/*
+------------+-------------+
| nom        | commandes   |
+------------+-------------+
| Produit 00 | 5,14        |
| Produit 07 | 4,10        |
| Produit 12 | 12,18       |
| Produit 2E | 16,46       |
| Produit 3C | 31,36       |
| Produit 52 | 15,42       |
| Produit 67 | 15,17,26    |
| Produit 6D | 23,29,40,41 |
| Produit 78 | 2,4         |
| Produit 8A | 23,41       |
| Produit 93 | 28,47       |
| Produit 95 | 22,32       |
| Produit C4 | 20,46       |
| Produit D6 | 7,33        |
| Produit D9 | 3,7         |
| Produit DD | 20,25       |
| Produit DE | 32,48       |
| Produit E1 | 6,22        |
| Produit FC | 10,21       |
+------------+-------------+
19 rows in set
*/

-- 4. Enregistrer le prix total à l’intérieur de chaque ligne des commandes, en fonction du prix unitaire et de la quantité
UPDATE commande_ligne
SET prix_total = quantite * prix_unitaire;
/*
Query OK, 120 rows affected
Rows matched: 120  Changed: 120  Warnings: 0
*/

-- 5. Obtenir le montant total pour chaque commande et y voir facilement la date associée à cette commande ainsi que le prénom et nom du client associé
SELECT c.id, c.date_achat, cl.prenom, cl.nom, SUM(l.prix_total) AS total
FROM commande c
JOIN client cl ON cl.id = c.client_id
JOIN commande_ligne l ON l.commande_id = c.id
GROUP BY c.id, c.date_achat, cl.prenom, cl.nom;
/*
+----+------------+------------+-----------+--------------------+
| id | date_achat | prenom     | nom       | total              |
+----+------------+------------+-----------+--------------------+
|  1 | 2019-01-01 | Arnaude    | Vallee    |  508.6299819946289 |
|  2 | 2019-01-03 | Gustave    | Collin    |   370.700008392334 |
|  3 | 2019-01-04 | Muriel     | Dupuis    |  132.3699951171875 |
|  4 | 2019-01-07 | Olivier    | Riou      | 2090.1800079345703 |
|  5 | 2019-01-08 | Patrick    | Saunier   |  954.2200012207031 |
|  6 | 2019-01-09 | Lucas      | Jung      |  764.3699951171875 |
|  7 | 2019-01-10 | Valentin   | Vespasien | 1111.6400451660156 |
|  8 | 2019-01-11 | Lucas      | Jung      | 1000.0800170898438 |
|  9 | 2019-01-11 | Christiane | Riou      |  1129.300048828125 |
| 10 | 2019-01-13 | Fabrice    | Foucher   | 1063.1699950695038 |
| 11 | 2019-01-14 | Emilien    | Camus     |                 97 |
| 12 | 2019-01-15 | Manon      | Durand    |  482.4499816894531 |
| 13 | 2019-01-16 | Amaury     | Payet     | 451.94000244140625 |
| 14 | 2019-01-16 | Olivier    | Riou      | 1223.3200073242188 |
| 15 | 2019-01-17 | Gustave    | Collin    | 1646.3099975585938 |
| 16 | 2019-01-18 | Maris      | Buisson   | 136.39999389648438 |
| 17 | 2019-01-19 | Manon      | Durand    | 1285.8099975585938 |
| 18 | 2019-01-20 | Patrick    | Saunier   | 1061.9199676513672 |
| 19 | 2019-01-21 | Gustave    | Collin    |  907.2000122070312 |
| 20 | 2019-01-22 | Patrick    | Saunier   | 1169.1499938964844 |
| 21 | 2019-01-23 | Patrick    | Saunier   |  510.0699920654297 |
| 22 | 2019-01-25 | Maris      | Buisson   | 1928.5899677276611 |
| 23 | 2019-01-27 | Emilien    | Camus     |  995.7600631713867 |
| 24 | 2019-01-29 | Christiane | Riou      | 238.99000358581543 |
| 25 | 2019-02-01 | Manon      | Durand    |  472.8200149536133 |
| 26 | 2019-02-02 | Maurice    | Huet      |                784 |
| 27 | 2019-02-02 | Muriel     | Dupuis    | 362.80998039245605 |
| 28 | 2019-02-03 | Muriel     | Dupuis    |  673.6500091552734 |
| 29 | 2019-02-04 | Arnaude    | Vallee    | 1255.0800018310547 |
| 30 | 2019-02-05 | Joachim    | Leon      |  114.4000015258789 |
| 31 | 2019-02-05 | Lucas      | Jung      |  751.6399841308594 |
| 32 | 2019-02-06 | Gustave    | Collin    |  700.9599952697754 |
| 33 | 2019-02-07 | Amaury     | Payet     | 441.84998321533203 |
| 34 | 2019-02-08 | Valentin   | Vespasien |   810.199951171875 |
| 35 | 2019-02-08 | Firmin     | Marais    |  93.68000030517578 |
| 36 | 2019-02-09 | Fabrice    | Foucher   |  554.7000122070312 |
| 37 | 2019-02-09 | Joachim    | Leon      |  185.2800064086914 |
| 38 | 2019-02-10 | Armel      | Vigneron  |  567.1300048828125 |
| 39 | 2019-02-11 | Maurice    | Huet      | 1398.0599975585938 |
| 40 | 2019-02-12 | Valentin   | Vespasien |  856.1400146484375 |
| 41 | 2019-02-12 | Valentin   | Vespasien |  573.0199966430664 |
| 42 | 2019-02-13 | Emilien    | Camus     |  719.5400085449219 |
| 43 | 2019-02-14 | Jacinthe   | Langlois  |  620.6799926757812 |
| 44 | 2019-02-15 | Jacinthe   | Langlois  | 1321.9100036621094 |
| 45 | 2019-02-16 | Lucas      | Jung      |  592.3199882507324 |
| 46 | 2019-02-17 | Christiane | Riou      |  1518.109977722168 |
| 47 | 2019-02-18 | Armel      | Vigneron  |  611.5200004577637 |
| 48 | 2019-02-19 | Valentin   | Vespasien | 2637.1799926757812 |
+----+------------+------------+-----------+--------------------+
48 rows in set
*/

-- 6. Enregistrer le montant total de chaque commande dans le champ intitulé “cache_prix_total”
UPDATE commande c
SET c.cache_prix_total = (
    SELECT SUM(l.prix_total)
    FROM commande_ligne l
    WHERE l.commande_id = c.id
);
/*
Query OK, 48 rows affected
Rows matched: 48  Changed: 48  Warnings: 0
*/

-- 7. Obtenir le montant global de toutes les commandes, pour chaque mois
SELECT YEAR(date_achat) AS annee, MONTH(date_achat) AS mois, SUM(cache_prix_total) AS total
FROM commande
GROUP BY YEAR(date_achat), MONTH(date_achat)
ORDER BY annee, mois;
/*
+-------+------+-------------------+
| annee | mois | total             |
+-------+------+-------------------+
|  2019 |    1 |  21259.5701751709 |
|  2019 |    2 | 18616.68003845215 |
+-------+------+-------------------+
2 rows in set
*/

-- 8. Obtenir la liste des 10 clients qui ont effectué le plus grand montant de commandes, et obtenir ce montant total pour chaque client.
SELECT cl.id, cl.prenom, cl.nom, SUM(c.cache_prix_total) AS total
FROM client cl
JOIN commande c ON c.client_id = cl.id
GROUP BY cl.id, cl.prenom, cl.nom
ORDER BY total DESC
LIMIT 10;
/*
+----+------------+-----------+--------------------+
| id | prenom     | nom       | total              |
+----+------------+-----------+--------------------+
|  2 | Valentin   | Vespasien |  5988.179931640625 |
| 17 | Patrick    | Saunier   | 3695.3599243164062 |
|  3 | Gustave    | Collin    | 3625.1701049804688 |
|  6 | Olivier    | Riou      |             3313.5 |
|  7 | Lucas      | Jung      | 3108.4100341796875 |
| 12 | Christiane | Riou      | 2886.4000396728516 |
|  9 | Manon      | Durand    |  2241.080047607422 |
|  8 | Maurice    | Huet      |   2182.06005859375 |
| 15 | Maris      | Buisson   |  2064.989959716797 |
| 13 | Jacinthe   | Langlois  | 1942.5900268554688 |
+----+------------+-----------+--------------------+
10 rows in set
*/

-- 9. Obtenir le montant total des commandes pour chaque date
SELECT date_achat, SUM(cache_prix_total) AS total
FROM commande
GROUP BY date_achat
ORDER BY date_achat;
/*
+------------+--------------------+
| date_achat | total              |
+------------+--------------------+
| 2019-01-01 |  508.6299743652344 |
| 2019-01-03 | 370.70001220703125 |
| 2019-01-04 |  132.3699951171875 |
| 2019-01-07 |  2090.179931640625 |
| 2019-01-08 |   954.219970703125 |
| 2019-01-09 |  764.3699951171875 |
| 2019-01-10 | 1111.6400146484375 |
| 2019-01-11 | 2129.3800659179688 |
| 2019-01-13 | 1063.1700439453125 |
| 2019-01-14 |                 97 |
| 2019-01-15 |  482.4499816894531 |
| 2019-01-16 | 1675.2600708007812 |
| 2019-01-17 |   1646.31005859375 |
| 2019-01-18 | 136.39999389648438 |
| 2019-01-19 |   1285.81005859375 |
| 2019-01-20 |     1061.919921875 |
| 2019-01-21 |  907.2000122070312 |
| 2019-01-22 | 1169.1500244140625 |
| 2019-01-23 | 510.07000732421875 |
| 2019-01-25 | 1928.5899658203125 |
| 2019-01-27 |  995.7600708007812 |
| 2019-01-29 | 238.99000549316406 |
| 2019-02-01 | 472.82000732421875 |
| 2019-02-02 | 1146.8099670410156 |
| 2019-02-03 |  673.6500244140625 |
| 2019-02-04 | 1255.0799560546875 |
| 2019-02-05 |  866.0400161743164 |
| 2019-02-06 |  700.9600219726562 |
| 2019-02-07 |  441.8499755859375 |
| 2019-02-08 |  903.8799514770508 |
| 2019-02-09 |  739.9800109863281 |
| 2019-02-10 |  567.1300048828125 |
| 2019-02-11 |   1398.06005859375 |
| 2019-02-12 | 1429.1600341796875 |
| 2019-02-13 |     719.5400390625 |
| 2019-02-14 |  620.6799926757812 |
| 2019-02-15 | 1321.9100341796875 |
| 2019-02-16 |  592.3200073242188 |
| 2019-02-17 | 1518.1099853515625 |
| 2019-02-18 |    611.52001953125 |
| 2019-02-19 |  2637.179931640625 |
+------------+--------------------+
41 rows in set
*/

-- 10. Ajouter une colonne intitulée “category” à la table contenant les commandes. Cette colonne contiendra une valeur numérique
ALTER TABLE commande ADD COLUMN category TINYINT UNSIGNED;
/*
Query OK, 0 rows affected
Records: 0  Duplicates: 0  Warnings: 0
*/

-- 11. Enregistrer la valeur de la catégorie, en suivant les règles suivantes :
--     - “1” pour les commandes de moins de 200€
--     - “2” pour les commandes entre 200€ et 500€
--     - “3” pour les commandes entre 500€ et 1.000€
--     - “4” pour les commandes supérieures à 1.000€
UPDATE commande
SET category = CASE
    WHEN cache_prix_total < 200 THEN 1
    WHEN cache_prix_total < 500 THEN 2
    WHEN cache_prix_total < 1000 THEN 3
    ELSE 4
END;
/*
Query OK, 48 rows affected
Rows matched: 48  Changed: 48  Warnings: 0
*/

-- 12. Créer une table intitulée “commande_category” qui contiendra le descriptif de ces catégories
CREATE TABLE commande_category (
    id TINYINT UNSIGNED NOT NULL,
    descriptif VARCHAR(255) NOT NULL,
    PRIMARY KEY (id)
);
/*
Query OK, 0 rows affected
*/

-- 13. Insérer les 4 descriptifs de chaque catégorie au sein de la table précédemment créée
INSERT INTO commande_category (id, descriptif) VALUES
(1, 'Commandes de moins de 200 euros'),
(2, 'Commandes entre 200 et 500 euros'),
(3, 'Commandes entre 500 et 1 000 euros'),
(4, 'Commandes de plus de 1 000 euros');
/*
Query OK, 4 rows affected
Records: 4  Duplicates: 0  Warnings: 0
*/

-- 14. Supprimer toutes les commandes (et les lignes des commandes) inférieur au 1er février 2019. Cela doit être effectué en 2 requêtes maximum
DELETE l
FROM commande_ligne l
JOIN commande c ON c.id = l.commande_id
WHERE c.date_achat < '2019-02-01';
/*
Query OK, 58 rows affected
*/

DELETE FROM commande
WHERE date_achat < '2019-02-01';
/*
Query OK, 24 rows affected
*/

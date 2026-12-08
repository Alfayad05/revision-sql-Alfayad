-- TP 1 · Villes et départements · réponses

-- 1. Obtenir la liste des 10 villes les plus peuplées en 2012
SELECT ville_nom_reel, ville_population_2012
FROM villes_france_free
ORDER BY ville_population_2012 DESC
LIMIT 10;
/*
+----------------+-----------------------+
| ville_nom_reel | ville_population_2012 |
+----------------+-----------------------+
| Paris          |               2211000 |
| Marseille      |                851400 |
| Lyon           |                474900 |
| Toulouse       |                439600 |
| Nice           |                344900 |
| Nantes         |                283300 |
| Strasbourg     |                272100 |
| Montpellier    |                253000 |
| Bordeaux       |                235900 |
| Lille          |                225800 |
+----------------+-----------------------+
10 rows in set
*/

-- 2. Obtenir la liste des 50 villes ayant la plus faible superficie
SELECT ville_nom_reel, ville_surface
FROM villes_france_free
ORDER BY ville_surface
LIMIT 50;
/*
+--------------------------+---------------+
| ville_nom_reel           | ville_surface |
+--------------------------+---------------+
| Castelmoron-d'Albret     |          0.04 |
| Plessix-Balisson         |          0.08 |
| Vaudherland              |          0.09 |
| Lannoy                   |          0.18 |
| Mallièvre                |           0.2 |
| Saint-Antoine            |           0.2 |
| La Ferrière-sur-Risle    |          0.24 |
| Sainte-Marie             |          0.28 |
| Bourg-le-Roi             |          0.36 |
| Mont-Louis               |          0.39 |
| Le Catelet               |          0.41 |
| Riverie                  |          0.42 |
| La Roche-Bernard         |          0.43 |
| Châtelaudren             |          0.46 |
| Moncontour               |          0.48 |
| Sainte-Foy-la-Grande     |          0.51 |
| Monpazier                |          0.53 |
| Sassis                   |          0.53 |
| Thuy                     |          0.53 |
| Saint-Laurent-sur-Saône  |          0.53 |
| Bécherel                 |          0.57 |
| Vieux-Port               |          0.57 |
| Fays-la-Chapelle         |          0.58 |
| Mont-Dauphin             |          0.58 |
| Saint-Jean-de-Losne      |          0.58 |
| Île-de-Sein              |           0.6 |
| Barfleur                 |           0.6 |
| Saint-Thiébault          |          0.61 |
| Neufvillage              |          0.61 |
| Le Mêle-sur-Sarthe       |          0.62 |
| Schirrhoffen             |          0.63 |
| La Walck                 |          0.68 |
| La Loge                  |          0.68 |
| Le Pré-Saint-Gervais     |           0.7 |
| Couptrain                |          0.71 |
| Armenteule               |          0.71 |
| Sainte-Ruffine           |          0.71 |
| Margency                 |          0.72 |
| Noës-près-Troyes         |          0.73 |
| Île-Molène               |          0.75 |
| Lugagnan                 |          0.75 |
| Chêne-Sec                |          0.76 |
| Gouzangrez               |          0.77 |
| Piazzali                 |          0.78 |
| Saint-Pantaléon          |          0.78 |
| Château-Verdun           |          0.79 |
| Estarvielle              |          0.82 |
| Trébons-de-Luchon        |          0.83 |
| Bourg-sous-Châtelet      |          0.84 |
| Locquénolé               |          0.85 |
+--------------------------+---------------+
50 rows in set
*/

-- 3. Obtenir la liste des départements d’outres-mer, c’est-à-dire ceux dont le numéro de département commencent par “97”
SELECT departement_code, departement_nom
FROM departement
WHERE departement_code LIKE '97%';
/*
+------------------+-----------------+
| departement_code | departement_nom |
+------------------+-----------------+
| 971              | Guadeloupe      |
| 972              | Martinique      |
| 973              | Guyane          |
| 974              | Réunion         |
| 976              | Mayotte         |
+------------------+-----------------+
5 rows in set
*/

-- 4. Obtenir le nom des 10 villes les plus peuplées en 2012, ainsi que le nom du département associé
SELECT v.ville_nom_reel, v.ville_population_2012, d.departement_nom
FROM villes_france_free v
JOIN departement d ON d.departement_code = v.ville_departement
ORDER BY v.ville_population_2012 DESC
LIMIT 10;
/*
+----------------+-----------------------+-------------------+
| ville_nom_reel | ville_population_2012 | departement_nom   |
+----------------+-----------------------+-------------------+
| Paris          |               2211000 | Paris             |
| Marseille      |                851400 | Bouches-du-Rhône  |
| Lyon           |                474900 | Rhône             |
| Toulouse       |                439600 | Haute-Garonne     |
| Nice           |                344900 | Alpes-Maritimes   |
| Nantes         |                283300 | Loire-Atlantique  |
| Strasbourg     |                272100 | Bas-Rhin          |
| Montpellier    |                253000 | Hérault           |
| Bordeaux       |                235900 | Gironde           |
| Lille          |                225800 | Nord              |
+----------------+-----------------------+-------------------+
10 rows in set
*/

-- 5. Obtenir la liste du nom de chaque département, associé à son code et du nombre de commune au sein de ces département, en triant afin d’obtenir en priorité les départements qui possèdent le plus de communes
SELECT d.departement_nom, d.departement_code, COUNT(*) AS nb_communes
FROM departement d
JOIN villes_france_free v ON v.ville_departement = d.departement_code
GROUP BY d.departement_code, d.departement_nom
ORDER BY nb_communes DESC;
/*
+-------------------------+------------------+-------------+
| departement_nom         | departement_code | nb_communes |
+-------------------------+------------------+-------------+
| Pas-de-Calais           | 62               |         895 |
| Aisne                   | 02               |         816 |
| Somme                   | 80               |         782 |
| Seine-Maritime          | 76               |         745 |
| Moselle                 | 57               |         730 |
| Côte-d'or               | 21               |         706 |
| Calvados                | 14               |         706 |
| Oise                    | 60               |         693 |
| Eure                    | 27               |         675 |
| Nord                    | 59               |         650 |
| Marne                   | 51               |         620 |
| Manche                  | 50               |         601 |
| Meurthe-et-Moselle      | 54               |         594 |
| Doubs                   | 25               |         594 |
| Haute-Garonne           | 31               |         589 |
| Saône-et-Loire          | 71               |         573 |
| Dordogne                | 24               |         557 |
| Pyrénées-Atlantiques    | 64               |         547 |
| Haute-Saône             | 70               |         545 |
| Jura                    | 39               |         544 |
| Gironde                 | 33               |         542 |
| Isère                   | 38               |         533 |
| Bas-Rhin                | 67               |         527 |
| Vosges                  | 88               |         515 |
| Seine-et-Marne          | 77               |         514 |
| Orne                    | 61               |         505 |
| Meuse                   | 55               |         500 |
| Hautes-Pyrénées         | 65               |         474 |
| Charente-Maritime       | 17               |         472 |
| Puy-de-Dôme             | 63               |         470 |
| Gers                    | 32               |         463 |
| Ardennes                | 08               |         463 |
| Yonne                   | 89               |         455 |
| Aude                    | 11               |         438 |
| Aube                    | 10               |         433 |
| Haute-Marne             | 52               |         433 |
| Ain                     | 01               |         419 |
| Charente                | 16               |         404 |
| Eure-et-Loir            | 28               |         403 |
| Haut-Rhin               | 68               |         377 |
| Sarthe                  | 72               |         375 |
| Côtes-d'armor           | 22               |         373 |
| Drôme                   | 26               |         369 |
| Maine-et-Loire          | 49               |         363 |
| Ile-et-Vilaine          | 35               |         353 |
| Gard                    | 30               |         353 |
| Hérault                 | 34               |         343 |
| Lot                     | 46               |         340 |
| Ardèche                 | 07               |         339 |
| Loiret                  | 45               |         334 |
| Ariège                  | 09               |         332 |
| Landes                  | 40               |         331 |
| Loire                   | 42               |         327 |
| Tarn                    | 81               |         323 |
| Allier                  | 03               |         320 |
| Lot-et-Garonne          | 47               |         319 |
| Nièvre                  | 58               |         312 |
| Deux-Sèvres             | 79               |         305 |
| Savoie                  | 73               |         305 |
| Aveyron                 | 12               |         304 |
| Haute-Savoie            | 74               |         294 |
| Rhône                   | 69               |         293 |
| Loir-et-Cher            | 41               |         291 |
| Cher                    | 18               |         290 |
| Corrèze                 | 19               |         286 |
| Finistère               | 29               |         283 |
| Vendée                  | 85               |         282 |
| Vienne                  | 86               |         281 |
| Indre-et-Loire          | 37               |         277 |
| Yvelines                | 78               |         262 |
| Mayenne                 | 53               |         261 |
| Morbihan                | 56               |         261 |
| Haute-Loire             | 43               |         260 |
| Creuse                  | 23               |         260 |
| Cantal                  | 15               |         260 |
| Indre                   | 36               |         247 |
| Haute-corse             | 2b               |         236 |
| Pyrénées-Orientales     | 66               |         226 |
| Loire-Atlantique        | 44               |         221 |
| Haute-Vienne            | 87               |         201 |
| Alpes-de-Haute-Provence | 04               |         200 |
| Essonne                 | 91               |         196 |
| Tarn-et-Garonne         | 82               |         195 |
| Val-d'oise              | 95               |         185 |
| Lozère                  | 48               |         185 |
| Hautes-Alpes            | 05               |         177 |
| Alpes-Maritimes         | 06               |         163 |
| Var                     | 83               |         153 |
| Vaucluse                | 84               |         151 |
| Corse-du-sud            | 2a               |         124 |
| Bouches-du-Rhône        | 13               |         119 |
| Territoire de Belfort   | 90               |         102 |
| Val-de-Marne            | 94               |          47 |
| Seine-Saint-Denis       | 93               |          40 |
| Hauts-de-Seine          | 92               |          36 |
| Guadeloupe              | 971              |          34 |
| Martinique              | 972              |          34 |
| Réunion                 | 974              |          24 |
| Guyane                  | 973              |          22 |
| Mayotte                 | 976              |          17 |
| Paris                   | 75               |           1 |
+-------------------------+------------------+-------------+
101 rows in set
*/

-- 6. Obtenir la liste des 10 plus grands départements, en terme de superficie
SELECT d.departement_nom, d.departement_code, SUM(v.ville_surface) AS superficie
FROM departement d
JOIN villes_france_free v ON v.ville_departement = d.departement_code
GROUP BY d.departement_code, d.departement_nom
ORDER BY superficie DESC
LIMIT 10;
/*
+------------------------+------------------+-------------------+
| departement_nom        | departement_code | superficie        |
+------------------------+------------------+-------------------+
| Guyane                 | 973              |             83531 |
| Gironde                | 33               | 9975.590021006763 |
| Landes                 | 40               | 9242.600034713745 |
| Dordogne               | 24               | 9060.009986400604 |
| Côte-d'or              | 21               | 8763.209993898869 |
| Aveyron                | 12               |  8735.12000989914 |
| Saône-et-Loire         | 71               | 8574.689991354942 |
| Marne                  | 51               | 8161.580004692078 |
| Puy-de-Dôme            | 63               | 7969.659985780716 |
| Pyrénées-Atlantiques   | 64               | 7644.760017037392 |
+------------------------+------------------+-------------------+
10 rows in set
*/

-- 7. Compter le nombre de villes dont le nom commence par “Saint”
SELECT COUNT(*) AS nb_villes
FROM villes_france_free
WHERE ville_nom_reel LIKE 'Saint%';
/*
+-----------+
| nb_villes |
+-----------+
|      4260 |
+-----------+
1 row in set
*/

-- 8. Obtenir la liste des villes qui ont un nom existants plusieurs fois, et trier afin d’obtenir en premier celles dont le nom est le plus souvent utilisé par plusieurs communes
SELECT ville_nom_reel, COUNT(*) AS nb_communes
FROM villes_france_free
GROUP BY ville_nom_reel
HAVING COUNT(*) > 1
ORDER BY nb_communes DESC;
/*
+----------------------------+-------------+
| ville_nom_reel             | nb_communes |
+----------------------------+-------------+
| Sainte-Colombe             |          14 |
| Saint-Sauveur              |          12 |
| Sainte-Marie               |          11 |
| Beaulieu                   |          11 |
| Saint-Loup                 |          10 |
| Saint-Aubin                |          10 |
| Saint-Rémy                 |          10 |
| Le Pin                     |          10 |
| Saint-Sulpice              |          10 |
| Saint-Christophe           |           9 |
| Beaumont                   |           9 |
| Saint-Médard               |           9 |
| Saint-Paul                 |           9 |
| Saint-Hilaire              |           9 |
| Saint-Michel               |           9 |
| Saint-Marcel               |           9 |
| Sainte-Croix               |           8 |
| Sainte-Radegonde           |           8 |
| Saint-Hippolyte            |           8 |
| Saint-Georges              |           8 |
| Verrières                  |           8 |
| Saint-Just                 |           8 |
| Forges                     |           8 |
| Saint-Léger                |           8 |
| Saint-Pierre               |           8 |
... (1687 lignes au total : seules les 25 premières sont recopiées)
+----------------------------+-------------+
1687 rows in set
*/

-- 9. Obtenir en une seule requête SQL la liste des villes dont la superficie est supérieur à la superficie moyenne
SELECT ville_nom_reel, ville_surface
FROM villes_france_free
WHERE ville_surface > (SELECT AVG(ville_surface) FROM villes_france_free);
/*
+-----------------------------------------------+---------------+
| ville_nom_reel                                | ville_surface |
+-----------------------------------------------+---------------+
| Péron                                         |         26.01 |
| Neuville-les-Dames                            |         26.59 |
| Hotonnes                                      |          28.4 |
| Songieu                                       |         20.58 |
| Chazey-sur-Ain                                |         21.95 |
| Culoz                                         |         19.36 |
| Marboz                                        |         40.14 |
| Foissiat                                      |         40.36 |
| Treffort-Cuisiat                              |         39.41 |
| Saint-Étienne-du-Bois                         |         28.38 |
| Hauteville-Lompnes                            |         50.34 |
| Saint-Trivier-sur-Moignans                    |         41.99 |
| Poncin                                        |         19.77 |
| Villereversure                                |         17.45 |
| Saint-Martin-du-Mont                          |         28.09 |
| Confrançon                                    |         18.17 |
| Saint-Didier-sur-Chalaronne                   |         24.98 |
| Condeissiat                                   |         21.64 |
| Chalamont                                     |         32.88 |
| Le Plantay                                    |         19.96 |
| Versailleux                                   |         18.77 |
| Saint-André-de-Corcy                          |         20.73 |
| Péronnas                                      |         17.55 |
| Saint-Jean-sur-Reyssouze                      |         27.48 |
| Neuville-sur-Ain                              |         19.79 |
... (10123 lignes au total : seules les 25 premières sont recopiées)
+-----------------------------------------------+---------------+
10123 rows in set
*/

-- 10. Obtenir la liste des départements qui possèdent plus de 2 millions d’habitants
SELECT d.departement_nom, d.departement_code, SUM(v.ville_population_2012) AS population
FROM departement d
JOIN villes_france_free v ON v.ville_departement = d.departement_code
GROUP BY d.departement_code, d.departement_nom
HAVING SUM(v.ville_population_2012) > 2000000
ORDER BY population DESC;
/*
+-----------------+------------------+------------+
| departement_nom | departement_code | population |
+-----------------+------------------+------------+
| Nord            | 59               |    2565600 |
| Paris           | 75               |    2211000 |
+-----------------+------------------+------------+
2 rows in set
*/

-- 11. Remplacez les tirets par un espace vide, pour toutes les villes commençant par “SAINT-” (dans la colonne qui contient les noms en majuscule)
UPDATE villes_france_free
SET ville_nom = REPLACE(ville_nom, '-', ' ')
WHERE ville_nom LIKE 'SAINT-%';
/*
Query OK, 3917 rows affected
Rows matched: 3917  Changed: 3917  Warnings: 0
*/

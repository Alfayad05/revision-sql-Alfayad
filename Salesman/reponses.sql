-- Salesman · Vendeurs, clients et commandes · réponses

-- 1. Écrivez une requête SQL pour trouver les détails des vendeurs originaires de la ville « Paris » ou de la ville « Rome ». Renvoyez salesman_id, nom, ville, commission
SELECT salesman_id, name, city, commission
FROM salesman
WHERE city IN ('Paris', 'Rome');
/*
+-------------+------------+-------+------------+
| salesman_id | name       | city  | commission |
+-------------+------------+-------+------------+
|        5002 | Nail Knite | Paris |       0.13 |
|        5006 | Mc Lyon    | Paris |       0.14 |
|        5007 | Paul Adam  | Rome  |       0.13 |
+-------------+------------+-------+------------+
3 rows in set
*/

-- 2. Écrivez une requête SQL pour sélectionner les commandes comprises entre 500 et 4 000 (les valeurs de début et de fin sont incluses). Exclure les commandes pour les montants 948,50 et 1983,43. Renvoyez ord_no, purch_amt, ord_date, customer_id et salesman_id.
SELECT ord_no, purch_amt, ord_date, customer_id, salesman_id
FROM orders
WHERE purch_amt BETWEEN 500 AND 4000
  AND purch_amt NOT IN (948.50, 1983.43);
/*
+--------+-----------+------------+-------------+-------------+
| ord_no | purch_amt | ord_date   | customer_id | salesman_id |
+--------+-----------+------------+-------------+-------------+
|  70005 |   2400.60 | 2012-07-27 |        3007 |        5001 |
|  70003 |   2480.40 | 2012-10-10 |        3009 |        5003 |
|  70013 |   3045.60 | 2012-04-25 |        3002 |        5001 |
+--------+-----------+------------+-------------+-------------+
3 rows in set
*/

-- 3. Écrivez une requête SQL pour localiser les vendeurs qui ne vivent pas dans la même ville que celle de leurs clients et qui ont reçu une commission de plus de 12 % de la part de l'entreprise. Nom du client de retour, ville du client, vendeur, ville du vendeur, commission.
SELECT c.cust_name, c.city AS customer_city, s.name AS salesman, s.city AS salesman_city, s.commission
FROM customer c
JOIN salesman s ON s.salesman_id = c.salesman_id
WHERE c.city <> s.city
  AND s.commission > 0.12;
/*
+--------------+---------------+------------+---------------+------------+
| cust_name    | customer_city | salesman   | salesman_city | commission |
+--------------+---------------+------------+---------------+------------+
| Graham Zusi  | California    | Nail Knite | Paris         |       0.13 |
| Julian Green | London        | Nail Knite | Paris         |       0.13 |
| Jozy Altidor | Moscow        | Paul Adam  | Rome          |       0.13 |
+--------------+---------------+------------+---------------+------------+
3 rows in set
*/

INSERT INTO salesman (salesman_id, name, city, commission) VALUES
(5017, 'OJ Simpsons', 'Florida', 0.15);
/*
Query OK, 1 row affected
*/

-- 4. Écrivez une requête SQL pour trouver les détails d'une commande. Renvoyez ord_no, ord_date, purch_amt, nom du client, grade, vendeur, commission.
SELECT o.ord_no, o.ord_date, o.purch_amt, c.cust_name, c.grade, s.name AS salesman, s.commission
FROM orders o
JOIN customer c ON c.customer_id = o.customer_id
JOIN salesman s ON s.salesman_id = o.salesman_id;
/*
+--------+------------+-----------+----------------+-------+------------+------------+
| ord_no | ord_date   | purch_amt | cust_name      | grade | salesman   | commission |
+--------+------------+-----------+----------------+-------+------------+------------+
|  70009 | 2012-09-10 |    270.65 | Brad Guzan     |  NULL | Pit Alex   |       0.11 |
|  70002 | 2012-10-05 |     65.26 | Nick Rimando   |   100 | James Hoog |       0.15 |
|  70004 | 2012-08-17 |    110.50 | Geoff Cameron  |   100 | Lauson Hen |       0.12 |
|  70005 | 2012-07-27 |   2400.60 | Brad Davis     |   200 | James Hoog |       0.15 |
|  70008 | 2012-09-10 |   5760.00 | Nick Rimando   |   100 | James Hoog |       0.15 |
|  70010 | 2012-10-10 |   1983.43 | Fabian Johnson |   300 | Mc Lyon    |       0.14 |
|  70003 | 2012-10-10 |   2480.40 | Geoff Cameron  |   100 | Lauson Hen |       0.12 |
|  70011 | 2012-08-17 |     75.29 | Jozy Altidor   |   200 | Paul Adam  |       0.13 |
|  70013 | 2012-04-25 |   3045.60 | Nick Rimando   |   100 | James Hoog |       0.15 |
|  70001 | 2012-10-05 |    150.50 | Graham Zusi    |   200 | Nail Knite |       0.13 |
|  70007 | 2012-09-10 |    948.50 | Graham Zusi    |   200 | Nail Knite |       0.13 |
|  70012 | 2012-06-27 |    250.45 | Julian Green   |   300 | Nail Knite |       0.13 |
+--------+------------+-----------+----------------+-------+------------+------------+
12 rows in set
*/

-- 5. Écrivez une instruction SQL pour joindre les tables salesman, customer et orders afin que la même colonne de chaque table apparaisse une fois et que seules les lignes relationnelles soient renvoyées
SELECT *
FROM orders
NATURAL JOIN customer
NATURAL JOIN salesman;
/*
+-------------+----------+-------------+--------+-----------+------------+----------------+-------+------------+------------+
| salesman_id | city     | customer_id | ord_no | purch_amt | ord_date   | cust_name      | grade | name       | commission |
+-------------+----------+-------------+--------+-----------+------------+----------------+-------+------------+------------+
|        5005 | London   |        3001 |  70009 |    270.65 | 2012-09-10 | Brad Guzan     |  NULL | Pit Alex   |       0.11 |
|        5001 | New York |        3002 |  70002 |     65.26 | 2012-10-05 | Nick Rimando   |   100 | James Hoog |       0.15 |
|        5001 | New York |        3007 |  70005 |   2400.60 | 2012-07-27 | Brad Davis     |   200 | James Hoog |       0.15 |
|        5001 | New York |        3002 |  70008 |   5760.00 | 2012-09-10 | Nick Rimando   |   100 | James Hoog |       0.15 |
|        5006 | Paris    |        3004 |  70010 |   1983.43 | 2012-10-10 | Fabian Johnson |   300 | Mc Lyon    |       0.14 |
|        5001 | New York |        3002 |  70013 |   3045.60 | 2012-04-25 | Nick Rimando   |   100 | James Hoog |       0.15 |
+-------------+----------+-------------+--------+-----------+------------+----------------+-------+------------+------------+
6 rows in set
*/

-- 6. Écrivez une instruction SQL pour créer un rapport avec le nom du client, la ville, le numéro de commande, la date de la commande et le montant de la commande par ordre croissant en fonction de la date de la commande afin de déterminer si l'un des clients existants a passé une commande ou non
SELECT c.cust_name, c.city, o.ord_no, o.ord_date, o.purch_amt
FROM customer c
LEFT JOIN orders o ON o.customer_id = c.customer_id
ORDER BY o.ord_date;
/*
+----------------+------------+--------+------------+-----------+
| cust_name      | city       | ord_no | ord_date   | purch_amt |
+----------------+------------+--------+------------+-----------+
| Nick Rimando   | New York   |  70013 | 2012-04-25 |   3045.60 |
| Julian Green   | London     |  70012 | 2012-06-27 |    250.45 |
| Brad Davis     | New York   |  70005 | 2012-07-27 |   2400.60 |
| Jozy Altidor   | Moscow     |  70011 | 2012-08-17 |     75.29 |
| Geoff Cameron  | Berlin     |  70004 | 2012-08-17 |    110.50 |
| Brad Guzan     | London     |  70009 | 2012-09-10 |    270.65 |
| Nick Rimando   | New York   |  70008 | 2012-09-10 |   5760.00 |
| Graham Zusi    | California |  70007 | 2012-09-10 |    948.50 |
| Graham Zusi    | California |  70001 | 2012-10-05 |    150.50 |
| Nick Rimando   | New York   |  70002 | 2012-10-05 |     65.26 |
| Fabian Johnson | Paris      |  70010 | 2012-10-10 |   1983.43 |
| Geoff Cameron  | Berlin     |  70003 | 2012-10-10 |   2480.40 |
+----------------+------------+--------+------------+-----------+
12 rows in set
*/

-- 1. Lister tous les clients.
SELECT *
FROM   clients;

-- 2. Lister les commandes d'au moins 100 MAD par montant décroissant.
SELECT   date_commande,
         montant_total
FROM     commandes
WHERE    montant_total >= 100
ORDER BY montant_total DESC;

-- 3. Lister les clients qui ont une carte de fidélité.
SELECT NOM,
       PRENOM,
       numéro_de_carte
FROM   clients
       INNER JOIN
       cartes_fidelite
       ON clients.ID_clients = cartes_fidelite.ID_cartes;


-- 4. Compter les commandes de chaque client, y compris les clients sans commande.
select NOM,PRENOM,count(commandes.ID_clients) as nombre_de_commandes
from clients left join commandes on clients.ID_clients= commandes.ID_clients group by NOM,PRENOM
-- 5. Calculer le montant total des commandes.
select sum(montant_total) as total from commandes 

-- 6. Trouver le montant de la commande la plus chère.
select max(montant_total) as total from commandes 

-- 7. Lister les clients ayant au moins deux commandes par nombre de commandes décroissant.
select NOM,PRENOM , count(commandes.ID_clients) as nombre_de_commandes
from clients inner join commandes on clients.ID_clients= 
commandes.ID_clients group by NOM,PRENOM
having count(commandes.ID_clients)>=2 order by nombre_de_commandes desc;
-- 8a. Insérer une commande de 120 MAD pour un client existant.
INSERT INTO commandes
VALUES
(10,'2026/11/14',120,4),




-- 8b. Modifier le montant de cette commande à 150 MAD.
update commandes set commandes.montant_total=150 where commandes.montant_total=150

-- 8c. Supprimer cette même commande.
DELETE from commandes where commandes.montant_total=120
-- ============================================================
-- Exercie noté : Analyse des ventes en SQL
-- ============================================================


-- ============================================================
-- PARTIE 1 : NOUS ALLONS COMMENCER PAR CREER LES DEUX TABLES
-- ET INSERER LES DONNEES DE CHAQUE TABLE APRES CREATION
-- ============================================================

-- Creation des tables clients et commandes

CREATE TABLE clients (
    id INTEGER,
    nom VARCHAR,
    zone VARCHAR,
    email VARCHAR
);

INSERT INTO clients VALUES
(1, 'Inès',  'Nord',   'ines@example.com'),
(2, 'Malik', 'Sud',    NULL),
(3, 'Sara',  'Centre', 'sara@example.com'),
(4, 'Noé',   'Nord',   NULL),
(5, 'Lina',  'Sud',    'lina@example.com');

CREATE TABLE commandes (
    id INTEGER,
    client_id INTEGER,
    produit VARCHAR,
    categorie VARCHAR,
    montant INTEGER,
    semaine INTEGER
);

INSERT INTO commandes VALUES
(1,  1, 'riz',     'épicerie', 3600, 1),
(2,  1, 'savon',   'hygiène',   800, 1),
(3,  2, 'huile',   'épicerie', 5000, 1),
(4,  3, 'lait',    'frais',    1500, 2),
(5,  2, 'riz',     'épicerie', 6000, 2),
(6,  4, 'tomates', 'frais',    2400, 2),
(7,  1, 'huile',   'épicerie', 2500, 3),
(8,  3, 'savon',   'hygiène',  1600, 3),
(9,  4, 'sucre',   'épicerie', 5400, 3),
(10, 2, 'lait',    'frais',    3000, 4),
(11, 3, 'riz',     'épicerie', 7200, 4),
(12, 1, 'tomates', 'frais',    1200, 4);

-- on verifie le contenu des deux tables

SELECT * FROM clients;

SELECT * FROM commandes;


-- ==============================================================
-- PARTIE 2 : Utilisation de SELECT filtré avec Where + Order By
-- ==============================================================

-- On va filtrer et afficher les commandes dont le montant est supérieur ou égal à 2500.

SELECT *
FROM commandes
WHERE montant >= 2000
ORDER BY montant DESC;

-- ============================================================== 
-- PARTIE 3 : JOIN entre deux tables
-- ==============================================================

-- Vu que dans la table commande, il y a seulement les id des clients, on va associer chaque commande au nom du client correspondant.

SELECT
commandes.id AS id_commande,
clients.id AS id_client,
clients.nom AS nom_client,
clients.zone,
commandes.produit,
commandes.categorie,
commandes.montant
FROM commandes
INNER JOIN clients
ON commandes.client_id=clients.id
ORDER BY commandes.id;

-- ============================================================== 
-- PARTIE 4 : Un GROUP BY avec agrégations (SUM,AVG) et un HAVING
-- ==============================================================

-- Ici, on fait un group by pour regrouper les commandes par client tout en calculant le montant total achété par client avec SUM et le montant    
-- moyen de chaque clients, on mets en ordre du plus grand achat tout un mettant un flitre de groupe qui est HAVING de tous les achats totaux > 4000

SELECT
clients.id AS id_client,
clients.nom AS nom_client,
SUM(commandes.montant) AS montant_total,
AVG(commandes.montant) AS montant_moyen,
FROM commandes
INNER JOIN clients
ON commandes.client_id=clients.id
GROUP BY clients.id, clients.nom
HAVING SUM(commandes.montant)>4000
ORDER BY montant_total DESC;

-- ===============================================================================
-- PARTIE 5 : CTE (WITH) AVEC DEUX ETAPES
-- ==============================================================================

WITH total_client AS (
SELECT
client_id,
SUM(montant) AS montant_total
FROM commandes
GROUP BY client_id
),

gros_client AS (
SELECT
clients.id AS Id_Client,
clients.nom AS Nom_Client,
total_client.montant_total
FROM total_client
INNER JOIN clients
ON total_client.client_id=clients.id
WHERE total_client.montant_total > 5000)

SELECT *
FROM gros_client
ORDER BY montant_total DESC;

-- =====================================================================================
-- WINDOW FUNCTION (RAW): On va attribuer un rang à chaque ligne des commandes
-- ====================================================================================

SELECT 
clients.nom AS Nom_Client,
commandes.id AS ID_Commande,
commandes.produit,
commandes.montant,
RANK() OVER (
ORDER BY commandes.montant DESC) AS Classement
FROM commandes
INNER JOIN clients
ON commandes.client_id=clients.id
;


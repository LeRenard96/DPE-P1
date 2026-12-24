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



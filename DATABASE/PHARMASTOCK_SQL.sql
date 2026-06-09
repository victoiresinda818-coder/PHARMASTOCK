-- TABLES PRINCIPALES

 CREATE TABLE batiment (
    id_batiment SERIAL PRIMARY KEY,
    nom_batiment VARCHAR(20),
    description TEXT,
    adresse VARCHAR(50)
);

CREATE TABLE depot (
    id_depot SERIAL PRIMARY KEY,
    nom_depot VARCHAR(30),
    adresse VARCHAR(20)
);

CREATE TABLE utilisateur (
    id_utilisateur SERIAL PRIMARY KEY,
    nom VARCHAR(20),
    prenom VARCHAR(30),
    matricule VARCHAR(50),
    tel VARCHAR(9),
    email VARCHAR(20)
);

CREATE TABLE produit (
    id_produit SERIAL PRIMARY KEY,
    nom_produit VARCHAR(20),
    dosage VARCHAR(30),
    conservation VARCHAR(50),
    description TEXT,
    molecule VARCHAR(100)
);

CREATE TABLE fabriquant (
    id_fabriquant SERIAL PRIMARY KEY,
    nom_fabriquant VARCHAR(20),
    tel VARCHAR(9),
    email VARCHAR(20)
);

CREATE TABLE fournisseur (
    id_fournisseur SERIAL PRIMARY KEY,
    nom_fournisseur VARCHAR(30),
    tel VARCHAR(9),
    email VARCHAR(20)
);

CREATE TABLE client (
    id_client SERIAL PRIMARY KEY,
    nom_client VARCHAR(20),
    prenom VARCHAR(30)
);

CREATE TABLE pharmacie (
    id_pharmacie SERIAL PRIMARY KEY,
    tel VARCHAR(9),
    nom_p VARCHAR(50),
    adresse VARCHAR(100)
);

CREATE TABLE categorie_produit (
    id_categorie SERIAL PRIMARY KEY,
    nom_categorie VARCHAR(20),
    description TEXT
);

CREATE TABLE commande (
    id_commande SERIAL PRIMARY KEY,
    date_commande DATE
);

CREATE TABLE niveau (
    id_niveau SERIAL PRIMARY KEY,
    num_niveau INT
);

-- TABLES DE NIVEAU 2

CREATE TABLE zone (
    id_zone SERIAL PRIMARY KEY,
    nom_zone VARCHAR(20),
    temperature VARCHAR(30),
    id_depot INT REFERENCES depot(id_depot)
);

CREATE TABLE secteur (
    id_secteur SERIAL PRIMARY KEY,
    nom_secteur VARCHAR(50),
    id_batiment INT REFERENCES batiment(id_batiment)
);

CREATE TABLE chambre_froide (
    id_chambre SERIAL PRIMARY KEY,
    description TEXT,
    capacite INT,
    code_chambre VARCHAR(50),
    id_batiment INT REFERENCES batiment(id_batiment)
);

-- TABLES DE NIVEAU 3

CREATE TABLE rayon (
    id_rayon SERIAL PRIMARY KEY,
    description TEXT,
    nom_rayon VARCHAR(20),
    id_secteur INT REFERENCES secteur(id_secteur)
);

CREATE TABLE etagere (
    id_etagere SERIAL PRIMARY KEY,
    niveau INT,
    id_rayon INT REFERENCES rayon(id_rayon)
);

CREATE TABLE emplacement (
    id_emplacement SERIAL PRIMARY KEY,
    description TEXT,
    id_etagere INT REFERENCES etagere(id_etagere)
);

-- TABLES DE NIVEAU 4

CREATE TABLE lot (
    id_lot SERIAL PRIMARY KEY,
    date_fabrication DATE,
    num_lot VARCHAR(20),
    quantite INT,
    id_produit INT REFERENCES produit(id_produit),
    id_zone INT REFERENCES zone(id_zone),
    date_peremption DATE
);

CREATE TABLE stock (
    id_stock SERIAL PRIMARY KEY,
    id_produit INT REFERENCES produit(id_produit),
    id_emplacement INT REFERENCES emplacement(id_emplacement),
    quantite INT
);

CREATE TABLE reception (
    id_reception SERIAL PRIMARY KEY,
    date_reception DATE,
    id_utilisateur INT REFERENCES utilisateur(id_utilisateur),
    id_fournisseur INT REFERENCES fournisseur(id_fournisseur)
);

CREATE TABLE livraison (
    id_livraison SERIAL PRIMARY KEY,
    date_livraison DATE,
    id_client INT REFERENCES client(id_client),
    id_utilisateur INT REFERENCES utilisateur(id_utilisateur)
);

CREATE TABLE code_barre (
    id_code SERIAL PRIMARY KEY,
    valeur_code VARCHAR(30),
    id_produit INT REFERENCES produit(id_produit)
);

CREATE TABLE inventaire (
    id_inventaire SERIAL PRIMARY KEY,
    date_inventaire DATE,
    description TEXT,
    id_utilisateur INT REFERENCES utilisateur(id_utilisateur)
);

CREATE TABLE scan (
    id_scan SERIAL PRIMARY KEY,
    id_utilisateur INT REFERENCES utilisateur(id_utilisateur),
    id_produit INT REFERENCES produit(id_produit)
);

-- TABLES DE NIVEAU 5

CREATE TABLE alerte (
    id_alerte SERIAL PRIMARY KEY,
    message TEXT,
    date_alerte DATE,
    id_lot INT REFERENCES lot(id_lot)
);

CREATE TABLE mouvement_stock (
    id_mouvement SERIAL PRIMARY KEY,
    date_mouvement DATE,
    type_mouvement VARCHAR(50),
    id_utilisateur INT REFERENCES utilisateur(id_utilisateur),
    id_lot INT REFERENCES lot(id_lot)
);
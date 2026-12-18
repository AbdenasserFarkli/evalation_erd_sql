-- Créer la base de données.
CREATE DATABASE boutique;

-- Créer la table des clients.
CREATE table clients(
    ID_clients INT PRIMARY KEY NOT NULL,
    NOM VARCHAR(50) NOT NULL,
    PRENOM VARCHAR(50) NOT NULL,
    EMAIL VARCHAR(100) UNIQUE NOT NULL
)

-- Créer la table des cartes de fidélité.
CREATE table cartes_fidelite(
    ID_cartes INT PRIMARY KEY NOT NULL,
    numéro_de_carte VARCHAR(50)   UNIQUE  NOT NULL,
    date_de_création VARCHAR(50) NOT NULL,
    client_titulaire  INT
    FOREIGN KEY (client_titulaire)
        REFERENCES clients(ID_clients)
        ON DELETE CASCADE
)

-- Créer la table des commandes.
CREATE table commandes(
    CommandesID INT PRIMARY KEY NOT NULL,
    date_commande date ,
    montant_total float,
    ID_clients int 
    FOREIGN KEY (ID_clients)
        REFERENCES clients(ID_clients)
        ON DELETE RESTRICT
)
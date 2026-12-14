CREATE DATABASE livraison_moto;
USE livraison_moto;

CREATE TABLE moto (
    id_moto INT AUTO_INCREMENT PRIMARY KEY,
    immatriculation VARCHAR(20) NOT NULL
);

CREATE TABLE livreur (
    id_livreur INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL
);

CREATE TABLE depot (
    id_depot INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL
);

CREATE TABLE zone (
    id_zone INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL
);

-- distance_km : aller simple
CREATE TABLE trajet (
    id_trajet INT AUTO_INCREMENT PRIMARY KEY,
    id_depot INT NOT NULL,
    id_zone INT NOT NULL,
    distance_km DECIMAL(6,2) NOT NULL,
    FOREIGN KEY (id_depot) REFERENCES depot(id_depot),
    FOREIGN KEY (id_zone) REFERENCES zone(id_zone)
);

CREATE TABLE tournee (
    id_tournee INT AUTO_INCREMENT PRIMARY KEY,
    id_moto INT NOT NULL,
    id_livreur INT NOT NULL,
    id_trajet INT NOT NULL,
    debut DATETIME NOT NULL,
    fin DATETIME NOT NULL,
    recette DECIMAL(12,2) NOT NULL,
    carburant DECIMAL(12,2) NOT NULL,
    FOREIGN KEY (id_moto) REFERENCES moto(id_moto),
    FOREIGN KEY (id_livreur) REFERENCES livreur(id_livreur),
    FOREIGN KEY (id_trajet) REFERENCES trajet(id_trajet)
);

CREATE TABLE panne (
    id_panne INT AUTO_INCREMENT PRIMARY KEY,
    id_moto INT NOT NULL,
    date_debut DATE NOT NULL,
    date_fin DATE NULL,
    FOREIGN KEY (id_moto) REFERENCES moto(id_moto)
);

CREATE TABLE versement_minimum (
    id_versement INT AUTO_INCREMENT PRIMARY KEY,
    id_moto INT NOT NULL,
    montant DECIMAL(12,2) NOT NULL,
    date_application DATE NOT NULL,
    FOREIGN KEY (id_moto) REFERENCES moto(id_moto)
);

CREATE TABLE parametre_salaire (
    id_parametre INT AUTO_INCREMENT PRIMARY KEY,
    date_application DATE NOT NULL,
    pct_superieur DECIMAL(5,2) NOT NULL,
    pct_inferieur DECIMAL(5,2) NOT NULL
);
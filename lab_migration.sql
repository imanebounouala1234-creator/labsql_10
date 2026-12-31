-- =========================================================================
-- Lab 10 : Migration, Import/Export (SQL & CSV)
-- =========================================================================

-- Étape 1 : Préparation des environnements (dev et prod)
CREATE DATABASE IF NOT EXISTS universite_dev
    CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE DATABASE IF NOT EXISTS universite_prod
    CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Peuplement de test (exemple)
USE universite_dev;

CREATE TABLE IF NOT EXISTS ETUDIANT (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL
);

CREATE TABLE IF NOT EXISTS INSCRIPTION (
    id INT AUTO_INCREMENT PRIMARY KEY,
    etudiant_id INT NOT NULL,
    date_inscription DATE NOT NULL,
    FOREIGN KEY (etudiant_id) REFERENCES ETUDIANT(id)
);

-- =========================================================================
-- Étape 5 : Export / Import CSV
-- =========================================================================
-- Export de la table INSCRIPTION vers un fichier CSV
SELECT *
INTO OUTFILE '/var/lib/mysql-files/inscriptions.csv'
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
FROM INSCRIPTION;

-- Création d'une table temporaire avec la même structure
CREATE TABLE inscriptions_csv LIKE INSCRIPTION;

-- Import du fichier CSV dans la table temporaire
LOAD DATA INFILE '/var/lib/mysql-files/inscriptions.csv'
INTO TABLE inscriptions_csv
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n';

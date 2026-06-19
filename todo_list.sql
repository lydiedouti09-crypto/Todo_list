create database todo_list;
USE todo_list;
CREATE TABLE utilisateurs (
    id_utilisateur INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    mot_de_passe VARCHAR(255) NOT NULL,
    date_inscription DATETIME DEFAULT CURRENT_TIMESTAMP
);
ALTER TABLE utilisateurs ADD COLUMN photo_profil VARCHAR(255) DEFAULT 'default.png';
CREATE TABLE Tache (
    id_tache INT AUTO_INCREMENT PRIMARY KEY,
    titre VARCHAR(100) NOT NULL,
    description TEXT,
    date_limite DATETIME DEFAULT CURRENT_TIMESTAMP,
    etat ENUM('En attente', 'Terminée') DEFAULT 'En attente',
    id_utilisateur INT NOT NULL,
    id_priorite INT NOT NULL,
    id_categorie INT,
    FOREIGN KEY (id_utilisateur) REFERENCES utilisateurs(id_utilisateur) ON DELETE CASCADE,
    FOREIGN KEY (id_priorite) REFERENCES priorites(id_priorite),
    FOREIGN KEY (id_categorie) REFERENCES categories(id_categorie) ON DELETE SET NULL 
    
);
ALTER TABLE Tache MODIFY COLUMN date_limite DATETIME;
CREATE TABLE priorites (
    id_priorite INT AUTO_INCREMENT PRIMARY KEY,
    niveau VARCHAR(20) NOT NULL
);
INSERT INTO priorites (niveau) VALUES
('Basse'),
('Moyenne'),
('Élevée');

CREATE TABLE categories (
    id_categorie INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    id_utilisateur INT NOT NULL,
    FOREIGN KEY (id_utilisateur) REFERENCES utilisateurs(id_utilisateur) ON DELETE CASCADE
);
INSERT INTO categories (nom, id_utilisateur) VALUES
('Études', 1),
('Travail', 1),
('Personnel', 1);

CREATE TABLE rappels (
    id_rappel INT AUTO_INCREMENT PRIMARY KEY,
    date_rappel DATETIME NOT NULL,
    id_tache INT NOT NULL,
    FOREIGN KEY (id_tache) REFERENCES Tache(id_tache) ON DELETE CASCADE
);


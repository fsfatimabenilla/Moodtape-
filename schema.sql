CREATE DATABASE IF NOT EXISTS moodtape;

USE moodtape;

CREATE TABLE playlist (
    id_playlist INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    pseudo_creator VARCHAR(100) NOT NULL,
    mood ENUM('study', 'gym', 'party', 'road_trip', 'chill') NOT NULL,
    publique_private BOOLEAN NOT NULL DEFAULT TRUE,
    date_create DATE NOT NULL DEFAULT (CURRENT_DATE)
);

CREATE TABLE morceaux (
    id_morceau INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    artist VARCHAR(70) NOT NULL,
    genre VARCHAR(50) NOT NULL,
    duree_sec INT NOT NULL CHECK (duree_sec > 0),
    annee_sortie INT,
    nombre_ecoute INT NOT NULL DEFAULT 0 CHECK (nombre_ecoute >= 0),
    date_ajout DATE NOT NULL DEFAULT (CURRENT_DATE),
    id_playlist INT NOT NULL,
    FOREIGN KEY (id_playlist) REFERENCES playlist(id_playlist) ON DELETE CASCADE
);

alter TABLE playlist modify  mood VARCHAR(100) NOT NULL ;

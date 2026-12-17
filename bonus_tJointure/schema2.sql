create database IF NOT EXISTS join_moodtape ;
use join_moodtape;

CREATE TABLE playlist (
    id_playlist INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    pseudo_creator VARCHAR(100) NOT NULL,
    mood VARCHAR(50) NOT NULL,
    publique_private BOOLEAN  DEFAULT TRUE,
    date_create DATE  DEFAULT (CURRENT_DATE)
);

CREATE TABLE morceaux (
    id_morceau INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    artist VARCHAR(70) NOT NULL,
    genre VARCHAR(50) NOT NULL,
    duree_sec INT NOT NULL CHECK (duree_sec > 0),
    annee_sortie INT,
    nombre_ecoute INT  DEFAULT 0 CHECK (nombre_ecoute >= 0),
    date_ajout DATE  DEFAULT (CURRENT_DATE)
);


CREATE TABLE playlist_morceaux (
    id_playlist INT not null,
    id_morceau INT not null ,

     FOREIGN KEY (id_playlist) REFERENCES playlist(id_playlist) ON DELETE CASCADE,
    FOREIGN KEY (id_morceau) REFERENCES morceaux(id_morceau) ON DELETE CASCADE

);
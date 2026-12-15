-- Insert 
INSERT INTO morceaux(title, artist, genre, duree_sec, annee_sortie, nombre_ecoute, id_playlist) VALUES
('Aicha', 'Khaled', 'Rai', 280, 2020, 2500, 1),
('Lalla Fatima', 'Daoudi', 'Chaabi', 270, 2023, 1400, 4),
('Lost chapter','Madd','Rap',500,2024,700,5)

-- update
SELECT * from morceaux WHERE id_morceau = 13;

UPDATE  morceaux SET nombre_ecoute = nombre_ecoute +1 WHERE id_morceau = 13;

-- delete
SELECT * from morceaux WHERE id_morceau = 16;

DELETE FROM morceaux WHERE id_morceau=16;
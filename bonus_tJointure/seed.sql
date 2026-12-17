INSERT INTO playlist (nom, pseudo_creator, mood, publique_private) VALUES
('Daily mix', 'fatima', 'study', TRUE),
('Art pop', 'sara', 'chill', TRUE),
('90s metal Classic', 'adam', 'party', FALSE),
('reading kafka', 'aya', 'road_trip', TRUE),
('Gym motivation', 'amine', 'gym', TRUE);

INSERT INTO morceaux (title, artist, genre, duree_sec, annee_sortie, nombre_ecoute) VALUES
('baba mimoun', 'fahd benchamsi', 'Gnaoua', 300, 2001, 467),
('let down', 'Radiohead', 'Electro', 490, 2017, 690),
('take me away', 'Peace Cult', 'Pop', 899, 2010, 20002),
('Creep', 'Radiohead', 'Alternative Rock', 238, 1992, 1200),
('No Surprises', 'Radiohead', 'Rock', 229, 1997, 850),
('Dreams', 'Fleetwood Mac', 'Rock', 257, 1977, 950),
('Back to Black', 'Amy Winehouse', 'Soul', 600, 2000, 123),
('Summertime Sadness', 'Lana Del Rey', 'Pop', 265, 2012, 780),
('Enter Sandman', 'Metallica', 'Metal', 331, 1991, 2000),
('My Own Summer', 'Deftones', 'Grunge', 301, 1991, 1800),
('Paranoid', 'Black Sabbath', 'Heavy Metal', 168, 1970, 1500),
('Chop Suey!', 'System of a Down', 'Metal', 210, 2001, 897),
('Kafka: The Metamorphosis', 'Literature Podcast', 'Podcast', 1800, 2024, 120),
('Understanding Franz Kafka', 'Book Talks', 'Podcast', 2400, 2023, 85),
('The Trial by Kafka', 'Literary Stories', 'Podcast', 2100, 2022, 60),
('Lose Yourself', 'Eminem', 'Hip-Hop', 326, 2002, 2500),
('Starboy', 'The Weeknd', 'R&B', 230, 2016, 1900),
('Numb', 'Linkin Park', 'Nu Metal', 185, 2003, 1700);

INSERT INTO playlist_morceaux (id_playlist, id_morceau) VALUES
(1, 1),
(1, 2),
(1, 3),
(1, 4),
(1, 5),

(2, 6),
(2, 7),
(2, 8),

(3, 9),
(3, 10),
(3, 11),
(3, 12),

(4, 13),
(4, 14),
(4, 15),

(5, 16),
(5, 17),
(5, 18);
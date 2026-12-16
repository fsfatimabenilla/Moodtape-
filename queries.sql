-- Niveau 1

-- Voir tout le catalogue.
SELECT * from morceaux ;

-- Voir le titre et l'artiste de chaque morceau.
SELECT title,artist from morceaux ;

-- Voir les playlists avec leur mood.
SELECT nom,mood from playlist ;

-- Voir les genres sans doublon.
SELECT distinct genre from morceaux ;


-- Niveau 2 :

-- Voir les morceaux de Rap.
SELECT * from morceaux WHERE genre='Rap';

-- Voir les morceaux de l'artiste Radiohead.
SELECT * from morceaux WHERE artist='Radiohead';

-- Voir les morceaux sortis entre 2020 et 2024.
SELECT * from morceaux WHERE annee_sortie between 2020 and 2024 ;

-- Voir les morceaux de plus de 4 minutes.
SELECT * from morceaux WHERE duree_sec > 240;

-- Voir les titres qui contiennent le mot "nuit".
SELECT * from morceaux WHERE title like '%nuit%';

-- Voir les morceaux de Raï, Chaâbi et Gnaoua.
SELECT * from morceaux WHERE genre IN('Rai','Chaabi','Gnaoua');

-- Voir les playlists privées avec le mood study.
SELECT * from playlist WHERE publique_private =0 and mood='study';


-- Niveau 3:

-- Voir les morceaux du plus récent au plus ancien.
SELECT * from morceaux order by annee_sortie desc ;

-- Voir les 5 morceaux les plus écoutés.
SELECT * from morceaux order by nombre_ecoute desc limit 5;

-- Voir les 3 morceaux les plus courts.
SELECT * from morceaux order by duree_sec asc limit 3;

-- Trier les morceaux par genre puis par titre.
SELECT * from morceaux order by genre asc  , title asc ;

-- Voir les 10 derniers morceaux ajoutés.
SELECT * from morceaux order by id_morceau desc limit 10 ;


-- Niveau 4 :

-- Connaître le nombre total de morceaux.
SELECT count(*) as total_morceau  from morceaux ;

-- Connaître la durée moyenne en secondes et en minutes arrondies.
SELECT round(avg(duree_sec),2) as dure_moyenn_sec , round(avg(duree_sec) / 60,2) as dure_moyenn_min from morceaux ;

-- Connaître la durée du morceau le plus long et du plus court.
SELECT max(duree_sec) as plusLong_morceau , min(duree_sec) as plusCourt_morceau from morceaux;

-- Connaître le total des écoutes de la plateforme.
SELECT sum(nombre_ecoute) as total_ecoute from morceaux;

-- Connaître la durée totale du catalogue en minutes.
SELECT round(sum(duree_sec) /60,2) as total_catalogue_min from morceaux ;

-- Connaître le nombre de morceaux dans la playlist numéro 1.
SELECT count(*) as total_morceau_P1 from morceaux WHERE id_playlist =1;


-- Niveau 5 :

-- Connaître le nombre de morceaux par genre.
SELECT genre, count(*) as nbr_morceaux from morceaux group by genre ;

-- Connaître les écoutes par artiste, du plus au moins écouté.
SELECT artist, sum(nombre_ecoute) AS total_ecoutes FROM morceaux group by artist order by total_ecoutes desc;

-- Voir les genres qui ont au moins 3 morceaux.
SELECT  genre, count(*) as nbr_morceaux from morceaux group by genre  having count(*)>=3;

-- Connaître le nombre de morceaux de chaque playlist.
SELECT id_playlist, count(*) as total_morceau from morceaux group by id_playlist ;

-- Voir les playlists qui contiennent au moins 5 morceaux.
SELECT id_playlist, count(*) as total_morceau from morceaux group by id_playlist  having count(*)>=5;
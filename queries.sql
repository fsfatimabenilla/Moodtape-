-- Niveau 1
SELECT * from morceaux ;

SELECT title,artist from morceaux ;

SELECT nom,mood from playlist ;

SELECT distinct genre from morceaux ;

-- Niveau 2 :
SELECT * from morceaux WHERE genre='Rap';

SELECT * from morceaux WHERE artist='Radiohead';

SELECT * from morceaux WHERE annee_sortie between 2020 and 2024 ;

SELECT * from morceaux WHERE duree_sec > 240;

SELECT * from morceaux WHERE title like '%nuit%';

SELECT * from morceaux WHERE genre IN('Rai','Chaabi','Gnaoua');

SELECT * from playlist WHERE publique_private =0 and mood='study';

-- Niveau 3:

SELECT * from morceaux order by annee_sortie desc ;

SELECT * from morceaux order by nombre_ecoute desc limit 5;

SELECT * from morceaux order by duree_sec asc limit 3;

SELECT * from morceaux order by genre asc  , title asc ;

SELECT * from morceaux order by id_morceau desc limit 10 ;

-- Niveau 4 :

SELECT count(*) as total_morceau  from morceaux ;

SELECT round(avg(duree_sec),2) as dure_moyenn_sec , round(avg(duree_sec) / 60,2) as dure_moyenn_min from morceaux ;

SELECT max(duree_sec) as plusLong_morceau , min(duree_sec) as plusCourt_morceau from morceaux;

SELECT sum(nombre_ecoute) as total_ecoute from morceaux;

SELECT round(sum(duree_sec) /60,2) as total_catalogue_min from morceaux ;

SELECT count(*) as total_morceau_P1 from morceaux WHERE id_playlist =1;

-- Niveau 5 :

SELECT genre, count(*) as nbr_morceaux from morceaux group by genre ;

SELECT artist, sum(nombre_ecoute) AS total_ecoutes FROM morceaux group by artist order by total_ecoutes desc;

SELECT  genre, count(*) as nbr_morceaux from morceaux group by genre  having count(*)>=3;

SELECT id_playlist, count(*) as total_morceau from morceaux group by id_playlist ;

SELECT id_playlist, count(*) as total_morceau from morceaux group by id_playlist  having count(*)>=5;

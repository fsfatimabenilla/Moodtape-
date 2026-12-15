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


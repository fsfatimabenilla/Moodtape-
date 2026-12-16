-- 1. Afficher les morceaux avec le nom et le mood de leur playlist.
select title,nom,mood from playlist join morceaux on playlist.id_playlist = morceaux.id_playlist ;


-- 2. Connaître la durée totale de chaque playlist, avec son nom.
select nom , sum(duree_sec) as duree_total from playlist join morceaux on playlist.id_playlist = morceaux.id_playlist group by nom;


-- 3. Voir les playlists vides.
select * from playlist left join morceaux on playlist.id_playlist = morceaux.id_playlist WHERE morceaux.id_playlist is null;


-- 4. Connaître le nombre de morceaux par mood.
select mood , count(title) as nbr_morceaux  from playlist join morceaux on playlist.id_playlist = morceaux.id_playlist group by mood ;
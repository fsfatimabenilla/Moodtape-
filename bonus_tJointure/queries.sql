select playlist.nom , morceaux.title from playlist 
join playlist_morceaux ON playlist.id_playlist = playlist_morceaux.id_playlist 
join morceaux ON playlist_morceaux.id_morceau = morceaux.id_morceau;
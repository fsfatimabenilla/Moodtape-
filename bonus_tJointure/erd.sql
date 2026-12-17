
Table playlist {
  id_playlist int [primary key, increment]
  nom varchar(100) [not null]
  pseudo_creator varchar(100) [not null]
  mood varchar(100) [not null]
  publique_private boolean [not null, default: true]
  date_create date [not null]
}

Table morceaux {
  id_morceau int [primary key, increment]
  title varchar(100) [not null]
  artist varchar(70) [not null]
  genre varchar(50) [not null]
  duree_sec int [not null]
  annee_sortie int
  nombre_ecoute int [not null, default: 0]
  date_ajout date [not null]
}

Table playlist_morceaux {
  id_playlist int [not null]
  id_morceau int [not null]

  indexes {
    (id_playlist, id_morceau) [pk]
  }
}

Ref: playlist.id_playlist < playlist_morceaux.id_playlist

Ref: morceaux.id_morceau < playlist_morceaux.id_morceau
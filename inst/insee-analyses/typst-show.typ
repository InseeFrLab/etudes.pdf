#let auteurs = [$auteurs$] //necessaire pour que le code typst des auteurs fonctionne dans le .qmd


#show: doc => insee-analyses(
  title: [$title$],
  collection: [$collection$],
  date_publication: [$date_publication$],
  numero: [$numero$],
  chapo: [$chapo$],
  chapo_taille: int($chapo_taille$),
  texte_taille: int($texte_taille$),
  titre_taille: int($titre_taille$),
  titre_principal_taille: int($titre_principal_taille$),
  bloc_texte_taille: int($bloc_texte_taille$),
  auteurs: auteurs,
  surtitre: [$surtitre$],
  logo_insee_header: "$logo_insee_header$",
  tetiere: "$tetiere$",
  logo_x: "$logo_x$",
  qrcode: "$qrcode$".replace("\\_", "_"),
  partenaire: [$partenaire$],
  logo_partenaire: "$logo_partenaire$",
  logo_donnees_compl: "$logo_donnees_compl$",
  
  doc
)



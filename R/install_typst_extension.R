# ==============================================================================
# Fonctions internes
# ==============================================================================

# Installe une extension Typst : copie l'intégralité du dossier source dans
# `_extensions`, puis déplace éventuellement les fichiers d'exemple `.qmd` à
# la racine du projet (répertoire de travail).
install_extension <- function(source_dir, dest_dir, deplacer_exemple) {
  if (source_dir == "") {
    stop("Source introuvable dans le package.")
  }

  if (!dir.exists(dest_dir)) {
    dir.create(dest_dir, recursive = TRUE)
  }

  # On copie TOUT le contenu (yml + dossier resources)
  file.copy(
    list.files(source_dir, full.names = TRUE),
    dest_dir,
    recursive = TRUE,
    overwrite = TRUE
  )

  message("Extension et ressources installées dans ", dest_dir)

  if (deplacer_exemple) {
    deplacer_exemples_qmd(dest_dir)
  }
}

# Déplace les fichiers d'exemple `.qmd` du dossier `_extensions` vers la
# racine du projet, sans jamais écraser un fichier existant.
deplacer_exemples_qmd <- function(dest_dir) {
  exemples <- list.files(dest_dir, pattern = "\\.qmd$", full.names = TRUE)

  for (exemple in exemples) {
    nom <- basename(exemple)
    cible <- file.path(getwd(), nom)

    if (file.exists(cible)) {
      message(
        "Le fichier d'exemple ",
        nom,
        " existe déjà à la racine du projet : il est conservé tel quel."
      )
    } else {
      copie_ok <- file.copy(exemple, cible)
      if (!copie_ok) {
        warning("Impossible de copier le fichier d'exemple ", nom, ".")
        next
      }
    }

    # Dans tous les cas, on retire la copie du dossier _extensions
    unlink(exemple)
  }
}


#' install_insee_flash_typst
#'
#' Prépare un fichier Insee Flash PDF à partir d'un fichier .qmd
#'
#' Installe l'extension Typst dédiée aux Insee Flash dans `_extensions/`.
#' Par défaut, le fichier d'exemple `.qmd` est déplacé à la racine du
#' projet afin qu'il soit directement utilisable.
#'
#' @param deplacer_exemple Logique. Si `TRUE` (valeur par défaut), le
#'   fichier d'exemple `.qmd` est déplacé du dossier `_extensions` vers la
#'   racine du projet (s'il existe déjà à la racine, il est conservé tel
#'   quel). Si `FALSE`, il reste dans `_extensions`.
#' @return `NULL`, appelé pour ses effets de bord.
#' @export
install_insee_flash_typst <- function(deplacer_exemple = TRUE) {
  install_extension(
    source_dir = system.file("insee-flash", package = "etudes.pdf"),
    dest_dir = "_extensions/insee-flash",
    deplacer_exemple = deplacer_exemple
  )
}


#' install_insee_analyses_typst
#'
#' Prépare un fichier Insee Analyses PDF à partir d'un fichier .qmd
#'
#' Installe l'extension Typst dédiée aux Insee Analyses dans `_extensions/`.
#' Par défaut, le fichier d'exemple `.qmd` est déplacé à la racine du
#' projet afin qu'il soit directement utilisable.
#'
#' @param deplacer_exemple Logique. Si `TRUE` (valeur par défaut), le
#'   fichier d'exemple `.qmd` est déplacé du dossier `_extensions` vers la
#'   racine du projet (s'il existe déjà à la racine, il est conservé tel
#'   quel). Si `FALSE`, il reste dans `_extensions`.
#' @return `NULL`, appelé pour ses effets de bord.
#' @export
install_insee_analyses_typst <- function(deplacer_exemple = TRUE) {
  install_extension(
    source_dir = system.file("insee-analyses", package = "etudes.pdf"),
    dest_dir = "_extensions/insee-analyses",
    deplacer_exemple = deplacer_exemple
  )
}

# install_insee_analyses_typst

Prépare un fichier Insee Analyses PDF à partir d'un fichier .qmd

## Usage

``` r
install_insee_analyses_typst(deplacer_exemple = TRUE)
```

## Arguments

- deplacer_exemple:

  Logique. Si `TRUE` (valeur par défaut), le fichier d'exemple `.qmd`
  est déplacé du dossier `_extensions` vers la racine du projet (s'il
  existe déjà à la racine, il est conservé tel quel). Si `FALSE`, il
  reste dans `_extensions`.

## Value

`NULL`, appelé pour ses effets de bord.

## Details

Installe l'extension Typst dédiée aux Insee Analyses dans
`_extensions/`. Par défaut, le fichier d'exemple `.qmd` est déplacé à la
racine du projet afin qu'il soit directement utilisable.

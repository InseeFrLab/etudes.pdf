# Tests des fonctions d'installation des extensions Typst

# Basculer dans un répertoire temporaire isolé, pour ne rien écrire dans le projet
in_tempdir <- function(code) {
  tmp <- tempfile("install-test")
  dir.create(tmp)
  old <- setwd(tmp)
  on.exit(setwd(old), add = TRUE)
  force(code)
}

test_that("install_insee_flash_typst déplace l'exemple à la racine par défaut", {
  in_tempdir({
    install_insee_flash_typst()

    # L'extension est installée
    expect_true(dir.exists("_extensions/insee-flash"))
    expect_true(file.exists("_extensions/insee-flash/_extension.yml"))
    expect_true(file.exists("_extensions/insee-flash/typst-template.typ"))

    # L'exemple a été déplacé à la racine, plus dans _extensions
    expect_true(file.exists("if157.qmd"))
    expect_false(file.exists("_extensions/insee-flash/if157.qmd"))
  })
})

test_that("deplacer_exemple = FALSE conserve l'exemple dans _extensions", {
  in_tempdir({
    install_insee_flash_typst(deplacer_exemple = FALSE)

    expect_true(file.exists("_extensions/insee-flash/if157.qmd"))
    expect_false(file.exists("if157.qmd"))
  })
})

test_that("un fichier existant à la racine n'est pas écrasé", {
  in_tempdir({
    writeLines("contenu personnalisé", "if157.qmd")

    install_insee_flash_typst()

    expect_equal(readLines("if157.qmd"), "contenu personnalisé")
    expect_false(file.exists("_extensions/insee-flash/if157.qmd"))
  })
})

test_that("install_insee_analyses_typst déplace ia144.qmd à la racine", {
  in_tempdir({
    install_insee_analyses_typst()

    expect_true(file.exists("_extensions/insee-analyses/_extension.yml"))
    expect_true(file.exists("ia144.qmd"))
    expect_false(file.exists("_extensions/insee-analyses/ia144.qmd"))
  })
})

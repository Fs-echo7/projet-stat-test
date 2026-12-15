loto <- loto_raw |>
  mutate(
    date_de_tirage = lubridate::dmy(date_de_tirage), # conversion en format date
    annee_numero_de_tirage = paste0(
      year(date_de_tirage),
      stringr::str_sub(as.character(annee_numero_de_tirage), -3)
    )
  ) |>
  rename(id = annee_numero_de_tirage)

table(loto$jour_de_tirage)
loto$jour_de_tirage <- stringr::str_trim(loto$jour_de_tirage)
table(loto$jour_de_tirage)

loto <- loto %>%
  select(
    -ends_with(c("codes_gagnants", "second_tirage")),
    -c(date_de_forclusion, numero_7, devise, `...50`)
  )

s3write_using(
  x = loto,
  FUN = write.csv,
  row.names = FALSE,      # Évite d'ajouter une colonne d'index inutile
  bucket = "id3241",
  object = "diffusion/projet/input/loto.csv"     # Chemin/nom du fichier dans le bucket
)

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


# Export df communes
aws.s3::s3write_using(
  loto,
  FUN = readr::write_csv,
  object = "diffusion/projet/input/loto.csv",
  bucket = "id3241",
  opts = list("region" = "")
)

numeros <- loto |>
  tidyr::pivot_longer(
    cols = starts_with("boule_"),
    values_to = "numero"
  ) |>
  group_by(numero) |>
  summarise(
    nombre_sorties = n(),
    derniere_sortie = max(date_de_tirage)
  )

numeros |>
  arrange(derniere_sortie)

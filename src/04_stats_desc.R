# Moyenne, min et max des gains (uniquement quand le jackpot est gagné)
loto |>
  filter(nombre_de_gagnant_au_rang1 > 0) |>
  summarise(
    gain_moyen = mean(rapport_du_rang1, na.rm = TRUE),
    gain_min = min(rapport_du_rang1, na.rm = TRUE),
    gain_max = max(rapport_du_rang1, na.rm = TRUE)
  )

# Proportion des tirages avec au moins un gagnant au rang 1
loto |>
  summarise(
    proportion_jackpot = mean(nombre_de_gagnant_au_rang1 > 0, na.rm = TRUE)
  )

loto <- loto |>
  mutate(nb_grilles_estime = nombre_de_gagnant_au_rang9 / 0.0925)

loto |>
  group_by(jour_de_tirage) |>
  summarise(
    moyenne_grilles = mean(nb_grilles_estime, na.rm = TRUE)
  ) |>
  arrange(desc(moyenne_grilles))

loto |>
  mutate(
    moyenne_numeros = rowMeans(across(starts_with("boule_")))
  ) |>
  ggplot(aes(x = moyenne_numeros)) +
  geom_histogram(
    bins = 50,
    fill = "steelblue",
    color = "white"
  ) +
  labs(
    title = "Distribution de la moyenne des cinq numéros tirés",
    x = "Moyenne des cinq numéros",
    y = "Nombre de tirages"
  ) +
  theme_minimal()

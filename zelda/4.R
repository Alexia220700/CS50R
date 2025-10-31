library(stringr)

# commemorate the work of Shigeru Miyamoto
load("zelda.RData")

zelda <- zelda |>
  group_by(producers) |>
  filter(str_detect(producers, "Shigeru Miyamoto")) |>
  group_by(title) |>
  slice_min(year) |>
  arrange(year, title, system)

save(zelda, file = "4.RData")
View(zelda)
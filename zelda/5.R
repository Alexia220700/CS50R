# identify the original releases for all titles with more than 1 producer
load("zelda.RData")

zelda <- zelda |>
  group_by(producers) |>
  filter(str_detect(producers, ",")) |>
  group_by(title) |>
  slice_min(year) |>
  arrange(year, title, system)

save(zelda, file = "5.RData")
View(zelda)


library(dplyr)

load("zelda.RData")
colnames(zelda) <- c("title", "year", "system", "directors", "producers", "designers", "programmers", "writers", "composers", "artists", "releases")

zelda <- zelda |>
  group_by(year) |>
  summarize(releases = n()) |>
  select(c("year", "releases")) |>
  arrange(desc(releases))


save(zelda, file = "2.RData")
View(zelda)
library(tidyr)
library(stringr)
library(readr)
library(dplyr)

zelda <- read_csv("zelda.csv")

# Dividing a column in 2 columns by using the separator
zelda <- zelda |>
  separate(
    col = release,
    into = c("year", "system"),
    sep = "-",
    remove = TRUE
  ) |>
  mutate(
    year = as.numeric(str_trim(year)),  # Trim THEN convert to numeric
    system = str_trim(system)           # Trim system
  )

zelda <- zelda |>
  pivot_wider(
    names_from = role,
    values_from = names
  )

colnames(zelda) <- c("title", "year", "system", "directors", "producers", "designers", "programmers", "writers", "composers", "artists")

save(zelda, file = "zelda.RData")
View(zelda)

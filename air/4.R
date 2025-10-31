library(tidyverse)
load("air.RData")

air <- air |>
  mutate(emissions = as.numeric(emissions)) |>
  filter(!is.na(emissions)) |>
  # Group by county and find the row with maximum emissions
  group_by(county) |>
  # Get the row with highest emissions, break ties by taking first occurrence
  slice_max(emissions, n = 1, with_ties = FALSE) |>
  ungroup()

View(air)
save(air, file = "5.RData")

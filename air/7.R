load("air.RData")

# Convert emissions to numeric and handle NAs
air <- air |>
  filter(!is.na(emissions)) |>
  # group by source and pollutant
  group_by(source = level_1, pollutant) |>
  # arrange alphabetically source and pollutant
  arrange(source, pollutant) |>
  summarize(emissions = sum(emissions)) |>
  # create the 3 columns
  select(source, pollutant, emissions)

save(air, file = "7.RData")
View(air)

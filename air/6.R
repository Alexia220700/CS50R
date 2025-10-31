load("air.RData")

# Convert emissions to numeric and handle NAs
air <- air |>
  filter(!is.na(emissions)) |>
  group_by(pollutant) |>
  summarize(emissions = sum(emissions)) |>
  arrange(desc(emissions)) |>
  select(c("pollutant", "emissions"))

save(air, file = "6.RData")
View(air)


